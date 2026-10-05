From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.relay: 0.40.0 -> 0.61.0
Date: Mon, 05 Oct 2026 11:49:19 +0000
Message-ID: <562701.c5993827211@nixpkgs.nixlore.dev>
In-Reply-To: <562701@nixpkgs.nixlore.dev>
References: <562701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562701#issuecomment-5993827211
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 562701`
Commit: [`e9a806465c7a742c3c078b162139238eb2be77c0`](https://github.com/NixOS/nixpkgs/commit/e9a806465c7a742c3c078b162139238eb2be77c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9a806465c7a742c3c078b162139238eb2be77c0..pull/562701/head))
Merge: [`3ae417c70cb0425742ced1c62118f1b8b8972b1e`](https://github.com/NixOS/nixpkgs/commit/3ae417c70cb0425742ced1c62118f1b8b8972b1e)

Logs: https://github.com/piotrkwiecinski/nixpkgs-review-gha/actions/runs/37304828774

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- php82Extensions.relay
- php83Extensions.relay
- phpExtensions.relay (php84Extensions.relay)
- php85Extensions.relay

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- php82Extensions.relay
- php83Extensions.relay
- phpExtensions.relay (php84Extensions.relay)
- php85Extensions.relay

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- php82Extensions.relay
- php83Extensions.relay
- phpExtensions.relay (php84Extensions.relay)
- php85Extensions.relay

---

Error logs: `aarch64-darwin`

php82Extensions.relay
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/rqgxsqsmcrrdqfwsv5k1yv1p3fr08w65-relay-v0.50.2-php8.2-darwin-arm64.tar.gz
source root is relay-v0.50.2-php8.2-darwin-arm64
setting SOURCE_DATE_EPOCH to timestamp 1790638160 of file &quot;relay-v0.50.2-php8.2-darwin-arm64/relay.stub.php&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
error: install_name_tool: changing install names or rpaths can&#x27;t be redone for: /nix/store/3a2ai33psww5bjdgkcimm8jrj5xp4a20-relay-0.50.2/lib/php/extensions/relay.so (for architecture arm64) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)</pre>

php83Extensions.relay
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/yd2dr018jv1xdihf6yknmh1ix2axa508-relay-v0.50.2-php8.3-darwin-arm64.tar.gz
source root is relay-v0.50.2-php8.3-darwin-arm64
setting SOURCE_DATE_EPOCH to timestamp 1790638160 of file &quot;relay-v0.50.2-php8.3-darwin-arm64/relay.stub.php&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
error: install_name_tool: changing install names or rpaths can&#x27;t be redone for: /nix/store/4dann7af0q07dqa3az2mf5hyfbsw0gqa-relay-0.50.2/lib/php/extensions/relay.so (for architecture arm64) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)</pre>

phpExtensions.relay
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/lla7wflf24q3qm5ln67198fnzw37xlc8-relay-v0.50.2-php8.4-darwin-arm64.tar.gz
source root is relay-v0.50.2-php8.4-darwin-arm64
setting SOURCE_DATE_EPOCH to timestamp 1790638160 of file &quot;relay-v0.50.2-php8.4-darwin-arm64/relay.stub.php&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
error: install_name_tool: changing install names or rpaths can&#x27;t be redone for: /nix/store/chfkasmccg8zd8kwis9nbrkdivwxmds8-relay-0.50.2/lib/php/extensions/relay.so (for architecture arm64) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)</pre>

php85Extensions.relay
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/js0gm76yy9wambrqkkqnrnklvc0p9gav-relay-v0.50.2-php8.5-darwin-arm64.tar.gz
source root is relay-v0.50.2-php8.5-darwin-arm64
setting SOURCE_DATE_EPOCH to timestamp 1790638160 of file &quot;relay-v0.50.2-php8.5-darwin-arm64/relay.stub.php&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
error: install_name_tool: changing install names or rpaths can&#x27;t be redone for: /nix/store/njfm8djkwd90v7dh4l5il9jrbq0dyl5k-relay-0.50.2/lib/php/extensions/relay.so (for architecture arm64) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)</pre>
