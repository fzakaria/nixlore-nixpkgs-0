From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: align formatting in dependency type tables
Date: Fri, 28 Nov 2025 04:24:54 +0000
Message-ID: <448875.rc2570439501@nixpkgs.nixlore.dev>
In-Reply-To: <448875.rc2545988863@nixpkgs.nixlore.dev>
References: <448875@nixpkgs.nixlore.dev> <448875.rc2545988863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448875#discussion_r2570439501
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -86,25 +86,25 @@ If both the dependency and depending packages aren't compilers or other machine-
> [...]
> -| build → host    | build                      | host                         |
> -| build → target  | build                      | target                       |
> -| host → *        | host                       | (none)                       |
> -| host → host     | host                       | host                         |
> -| host → target   | host                       | target                       |
> -| target → *      | target                     | (none)                       |
> -| target → target | target                     | target                       |
> +| `host → target`   | Dependency’s host platform | Dependency’s target platform |

Why did they change "Dependency type" to `host → target`? I don't quite understand...
