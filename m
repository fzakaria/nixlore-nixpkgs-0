From: "schra" <schra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: align formatting in dependency type tables
Date: Wed, 10 Dec 2025 10:33:27 +0000
Message-ID: <448875.rc2606096811@nixpkgs.nixlore.dev>
In-Reply-To: <448875.rc2545988863@nixpkgs.nixlore.dev>
References: <448875@nixpkgs.nixlore.dev> <448875.rc2545988863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448875#discussion_r2606096811
X-GitHub-Login: schra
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

Yes exactly, I copied it from the other table. I changed both tables to "Dependency type" now. https://github.com/NixOS/nixpkgs/pull/448875/commits/69c7504aa61226529fc4bc095be11e9f201e488c
