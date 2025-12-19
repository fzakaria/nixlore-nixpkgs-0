From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prisma, prisma-engines: 6.19.0 -> 7.0.1
Date: Fri, 19 Dec 2025 19:25:28 +0000
Message-ID: <472380.rc2636058539@nixpkgs.nixlore.dev>
In-Reply-To: <472380.rc2636045283@nixpkgs.nixlore.dev>
References: <472380@nixpkgs.nixlore.dev> <472380.rc2636045283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472380#discussion_r2636058539
X-GitHub-Login: jnsgruk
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

Fixed in https://github.com/NixOS/nixpkgs/pull/472380/commits/688c34105ce3ae93675b898f725f8d52d1124bdf
