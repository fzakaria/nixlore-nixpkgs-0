From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnxcmp: init at 4.2.0
Date: Mon, 09 Feb 2026 17:26:28 +0000
Message-ID: <476718.c3872958423@nixpkgs.nixlore.dev>
In-Reply-To: <476718@nixpkgs.nixlore.dev>
References: <476718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476718#issuecomment-3872958423
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476718`
Commit: [`43a7de49b75f9086a211e73795a54e467e00506c`](https://github.com/NixOS/nixpkgs/commit/43a7de49b75f9086a211e73795a54e467e00506c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/43a7de49b75f9086a211e73795a54e467e00506c..pull/476718/head))
Merge: [`3b069ab1f309f3d2a1cb54c7b5f3b367f1c7c75b`](https://github.com/NixOS/nixpkgs/commit/3b069ab1f309f3d2a1cb54c7b5f3b367f1c7c75b)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/21834126952

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rnxcmp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rnxcmp

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- rnxcmp

---

Error logs: `aarch64-darwin`

rnxcmp
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/yj1j2gc9ywdpyqpy94njx6bdmh0vmg2l-RNXCMP_4.2.0_src.tar.gz
source root is RNXCMP_4.2.0_src
setting SOURCE_DATE_EPOCH to timestamp 1754294026 of file &quot;RNXCMP_4.2.0_src/docs/CHANGES.txt&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
ln: failed to create symbolic link &#x27;/nix/store/rirrfq1sr8xhmnh1sz5jf58lxwpclw8j-rnxcmp-4.2.0/bin/crx2rnx&#x27;: File exists</pre>
