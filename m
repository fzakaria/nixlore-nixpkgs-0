From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junie: init at 888.26
Date: Fri, 27 Feb 2026 13:42:38 +0000
Message-ID: <494818.c3973031420@nixpkgs.nixlore.dev>
In-Reply-To: <494818@nixpkgs.nixlore.dev>
References: <494818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494818#issuecomment-3973031420
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494818`
Commit: [`9aa199d9742de2e25f87ff9a6d7f77b68681956a`](https://github.com/NixOS/nixpkgs/commit/9aa199d9742de2e25f87ff9a6d7f77b68681956a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9aa199d9742de2e25f87ff9a6d7f77b68681956a..pull/494818/head))
Merge: [`af5875c3c8e7d224d104cf81d526e2df58e1795f`](https://github.com/NixOS/nixpkgs/commit/af5875c3c8e7d224d104cf81d526e2df58e1795f)

Logs: https://github.com/Zaczero/nixpkgs-review-gha/actions/runs/22488402581

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- junie

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- junie

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- junie

---

Error logs: `aarch64-darwin`

junie
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/9kzbpc1zkxr0zk9j398khb48f0mk5yjw-junie-release-888.26-macos-aarch64.zip
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1772126312 of file &quot;./junie&quot;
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
cp: cannot stat &#x27;junie-app&#x27;: No such file or directory</pre>
