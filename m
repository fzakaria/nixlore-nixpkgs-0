From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ostui: init at 1.0.4
Date: Sat, 06 Sep 2025 17:06:01 +0000
Message-ID: <440684.c3262636123@nixpkgs.nixlore.dev>
In-Reply-To: <440684@nixpkgs.nixlore.dev>
References: <440684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440684#issuecomment-3262636123
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 440684`
Commit: [`333cc9e7cc3016ef954a7e200c790dfc7a83aeb4`](https://github.com/NixOS/nixpkgs/commit/333cc9e7cc3016ef954a7e200c790dfc7a83aeb4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/333cc9e7cc3016ef954a7e200c790dfc7a83aeb4..pull/440684/head))
Merge: [`1fc5fb83dac101a0eb7da1f8966d153e5cdfe8e3`](https://github.com/NixOS/nixpkgs/commit/1fc5fb83dac101a0eb7da1f8966d153e5cdfe8e3)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/17517031050

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ostui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ostui

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ostui

---

Error logs: `x86_64-darwin`

ostui
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/7pbmyxm1993w2j9z8jjjxyvks7dibcpl-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage .
# ser1.net/ostui/remote
remote/mpmedia_mac.go:198:35: cannot use positionSeconds (variable of type float64) as int value in argument to mp.player.SeekAbsolute</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ostui

---

Error logs: `aarch64-darwin`

ostui
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/7pbmyxm1993w2j9z8jjjxyvks7dibcpl-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage .
# ser1.net/ostui/remote
remote/mpmedia_mac.go:198:35: cannot use positionSeconds (variable of type float64) as int value in argument to mp.player.SeekAbsolute</pre>
