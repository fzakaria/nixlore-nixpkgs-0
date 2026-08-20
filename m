From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] par2cmdline: modernize
Date: Thu, 20 Aug 2026 20:09:48 +0000
Message-ID: <554721.c5361107682@nixpkgs.nixlore.dev>
In-Reply-To: <554721@nixpkgs.nixlore.dev>
References: <554721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554721#issuecomment-5361107682
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132c5b1`](https://github.com/Defelo/nixpkgs-review-gha/commit/132c5b17c5029eb6ab400b04e28cb7e43be8b57d))

Command: `nixpkgs-review pr 554721`
Commit: [`fd6547ea46f58ca7a379e194ae805ac81424a0ef`](https://github.com/NixOS/nixpkgs/commit/fd6547ea46f58ca7a379e194ae805ac81424a0ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd6547ea46f58ca7a379e194ae805ac81424a0ef..pull/554721/head))
Merge: [`050266d3a5108f3276f02de0ab3d7758ee20c997`](https://github.com/NixOS/nixpkgs/commit/050266d3a5108f3276f02de0ab3d7758ee20c997)

Triggered by @coolcuber (35880825)
Logs: https://github.com/coolcuber/nixpkgs-review-gha/actions/runs/32403489068/attempts/1

---
### `x86_64-linux`
:x: 4 packages still failing to build (also failed on master):

- datalad-gooey (python314Packages.datalad-gooey)
- python313Packages.datalad-gooey
- python313Packages.datalad-next
- python314Packages.datalad-next
:white_check_mark: 14 packages built:

- bup
- datalad
- deja-dup
- duplicity
- duply
- git-annex (haskellPackages.git-annex)
- git-annex-metadata-gui
- par2cmdline
- python313Packages.datalad
- python313Packages.git-annex-adapter
- python313Packages.heudiconv
- python314Packages.datalad
- python314Packages.git-annex-adapter
- python314Packages.heudiconv

---
### `aarch64-linux`
:x: 4 packages still failing to build (also failed on master):

- datalad-gooey (python314Packages.datalad-gooey)
- python313Packages.datalad-gooey
- python313Packages.datalad-next
- python314Packages.datalad-next
:white_check_mark: 14 packages built:

- bup
- datalad
- deja-dup
- duplicity
- duply
- git-annex (haskellPackages.git-annex)
- git-annex-metadata-gui
- par2cmdline
- python313Packages.datalad
- python313Packages.git-annex-adapter
- python313Packages.heudiconv
- python314Packages.datalad
- python314Packages.git-annex-adapter
- python314Packages.heudiconv

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 4 packages failed to build:

- python313Packages.datalad
- python313Packages.heudiconv
- python314Packages.datalad
- python314Packages.heudiconv
:x: 4 packages still failing to build (also failed on master):

- datalad-gooey (python314Packages.datalad-gooey)
- python313Packages.datalad-gooey
- python313Packages.datalad-next
- python314Packages.datalad-next
:white_check_mark: 8 packages built:

- bup
- datalad
- duplicity
- duply
- git-annex (haskellPackages.git-annex)
- par2cmdline
- python313Packages.git-annex-adapter
- python314Packages.git-annex-adapter
