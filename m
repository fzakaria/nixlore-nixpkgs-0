From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.smtml: 0.24.0 -> 0.25.0
Date: Fri, 17 Apr 2026 19:52:44 +0000
Message-ID: <510982.c4270839984@nixpkgs.nixlore.dev>
In-Reply-To: <510982@nixpkgs.nixlore.dev>
References: <510982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510982#issuecomment-4270839984
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#510982](https://github.com/NixOS/nixpkgs/pull/510982)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510982`
Commit: [`9dc1812d9a6c84f19f22f5c9d674d8a799bca7bf`](https://github.com/NixOS/nixpkgs/commit/9dc1812d9a6c84f19f22f5c9d674d8a799bca7bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9dc1812d9a6c84f19f22f5c9d674d8a799bca7bf..pull/510982/head))
Merge: [`907e924ef487b1e464b53e9558eb589bc6bf8084`](https://github.com/NixOS/nixpkgs/commit/907e924ef487b1e464b53e9558eb589bc6bf8084)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/24581801869

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ocamlPackages.smtml (ocamlPackages_latest.smtml)
- ocamlPackages.symex (ocamlPackages_latest.symex)
- owi

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- ocamlPackages.smtml (ocamlPackages_latest.smtml)
- ocamlPackages.symex (ocamlPackages_latest.symex)
- owi

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- ocamlPackages.smtml (ocamlPackages_latest.smtml)
- ocamlPackages.symex (ocamlPackages_latest.symex)

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- ocamlPackages.smtml (ocamlPackages_latest.smtml)
- ocamlPackages.symex (ocamlPackages_latest.symex)

---

Error logs: `aarch64-darwin`

ocamlPackages.smtml
<pre>Done: 98% (917/927, 10 left) (jobs: 3)

Done: 99% (918/927, 9 left) (jobs: 3)

Done: 99% (921/927, 6 left) (jobs: 1)

Done: 99% (922/927, 5 left) (jobs: 1)

Done: 99% (923/927, 4 left) (jobs: 1)

Done: 99% (924/927, 3 left) (jobs: 1)

Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Warning: Cache directories could not be created: Operation not permitted;
disabling cache
Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
Error: Program codesign not found in the tree or in PATH
Hint: codesign should be part of the macOS installation</pre>
