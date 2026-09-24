From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] docker: 29.8.0 -> 29.8.1
Date: Thu, 24 Sep 2026 09:07:56 +0000
Message-ID: <566320.c5811214536@nixpkgs.nixlore.dev>
In-Reply-To: <566320@nixpkgs.nixlore.dev>
References: <566320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566320#issuecomment-5811214536
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 566320`
Commit: [`19999bd7a192e8101fc3cc676b03493250acf3c4`](https://github.com/NixOS/nixpkgs/commit/19999bd7a192e8101fc3cc676b03493250acf3c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/19999bd7a192e8101fc3cc676b03493250acf3c4..pull/566320/head))
Merge: [`04b74b8f00ddeedc372d1aedc543a630f1e48c89`](https://github.com/NixOS/nixpkgs/commit/04b74b8f00ddeedc372d1aedc543a630f1e48c89)

Triggered by @axodentally (24368475)
Logs: https://github.com/axodentally/nixpkgs-review-gha/actions/runs/35974564947/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- copacetic
:white_check_mark: 17 packages built:

- airlift
- charliecloud
- docker (docker_29)
- docker-client
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- fn-cli
- gefyra
- pipework
- python313Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker
- tarsum
- wrkflw
- clickable
- devcontainer

---
### `aarch64-linux`
:white_check_mark: 18 packages built:

- airlift
- copacetic
- charliecloud
- docker (docker_29)
- docker-client
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- fn-cli
- gefyra
- pipework
- devcontainer
- python313Packages.jupyter-repo2docker
- tarsum
- wrkflw
- clickable
- python314Packages.jupyter-repo2docker

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- devcontainer
:white_check_mark: 13 packages built:

- airlift
- clickable
- copacetic
- docker (docker-client, docker_29)
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- fn-cli
- python313Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker
- tarsum
- wrkflw

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 14 packages built:

- airlift
- clickable
- copacetic
- devcontainer
- docker (docker-client, docker_29)
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- fn-cli
- python313Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker
- tarsum
- wrkflw
