From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prisma, prisma-engines: 6.19.0 -> 7.0.1
Date: Fri, 19 Dec 2025 19:20:19 +0000
Message-ID: <472380.rc2636045283@nixpkgs.nixlore.dev>
In-Reply-To: <472380.patch.688c34105ce3@nixpkgs.nixlore.dev>
References: <472380@nixpkgs.nixlore.dev> <472380.patch.688c34105ce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472380#discussion_r2636045283
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prisma-engines_7/package.nix b/pkgs/by-name/pr/prisma-engines_7/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    export GIT_HASH=0000000000000000000000000000000000000000
> +  '';
> +
> +  cargoBuildFlags = [
> +    "-p"
> +    "schema-engine-cli"
> +    "-p"
> +    "prisma-fmt"

Let's not build `prisma-fmt` for Prisma 7, it can be dropped at any time since it's not used by the ORM itself anymore.
```suggestion
```
