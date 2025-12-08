From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docker_29: init at 29.1.2, docker_28: 28.5.1 -> 28.5.2, docker: default to docker_29
Date: Mon, 08 Dec 2025 15:17:54 +0000
Message-ID: <469004.c3627428117@nixpkgs.nixlore.dev>
In-Reply-To: <469004@nixpkgs.nixlore.dev>
References: <469004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469004#issuecomment-3627428117
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 469004`
Commit: `659491fe0381dd37782b4abe9225f805f3401643`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tarsum
- tests.devShellTools.nixos

  :white_check_mark: 21 packages built:

- airlift
- airlift.dist
- charliecloud
- copacetic
- devcontainer
- docker (docker_29)
- docker-client
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- docker_28
- fn-cli
- gefyra
- pipework
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- wrkflw

---

Error logs: `x86_64-linux`

tarsum
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
tarsum.go:8:2: cannot find package &quot;github.com/docker/docker/pkg/tarsum&quot; in any of:
	/nix/store/0a3dyfq09dnkw28ap2i450wjimvdmv6s-go-1.25.4/share/go/src/github.com/docker/docker/pkg/tarsum (from $GOROOT)
	/build/tarsum/src/github.com/docker/docker/pkg/tarsum (from $GOPATH)</pre>
