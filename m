From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: align formatting in dependency type tables
Date: Thu, 20 Nov 2025 13:02:04 +0000
Message-ID: <448875.rc2545991468@nixpkgs.nixlore.dev>
In-Reply-To: <448875.patch.69c7504aa612@nixpkgs.nixlore.dev>
References: <448875@nixpkgs.nixlore.dev> <448875.patch.69c7504aa612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448875#discussion_r2545991468
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -327,14 +327,14 @@ Dependency propagation takes cross compilation into account, meaning that depend
> [...]
> -| ------------------- | ------------------- | -------- | --------------------------------------------- |
> -| `build --> build`   | `depsBuildBuild`    | `-1, -1` | compilers for build helpers                   |
> -| `build --> host`    | `nativeBuildInputs` | `-1, 0`  | build tools, compilers, setup hooks           |
> -| `build --> target`  | `depsBuildTarget`   | `-1, 1`  | compilers to build stdlibs to run on target   |
> -| `host --> host`     | `depsHostHost`      | `0, 0`   | compilers to build C code at runtime (rare)   |
> -| `host --> target`   | `buildInputs`       | `0, 1`   | libraries                                     |
> -| `target --> target` | `depsTargetTarget`  | `1, 1`   | stdlibs to run on target                      |
> +| `host → target`   | attribute name      | offset   | typical purpose                               |

Not sure why it is also host to target here...
