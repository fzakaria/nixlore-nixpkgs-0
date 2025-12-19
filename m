From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prisma, prisma-engines: 6.19.0 -> 7.0.1
Date: Fri, 19 Dec 2025 15:03:57 +0000
Message-ID: <472380.rc2635380372@nixpkgs.nixlore.dev>
In-Reply-To: <472380.patch.688c34105ce3@nixpkgs.nixlore.dev>
References: <472380@nixpkgs.nixlore.dev> <472380.patch.688c34105ce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472380#discussion_r2635380372
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prisma-engines_7/package.nix b/pkgs/by-name/pr/prisma-engines_7/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  meta = with lib; {
> +    description = "Collection of engines that power the core stack for Prisma";
> +    homepage = "https://www.prisma.io/";
> +    license = licenses.asl20;
> +    platforms = platforms.unix;
> +    mainProgram = "prisma";
> +    maintainers = with maintainers; [
> +      tomhoule

Tom doesn't work at Prisma anymore and he's not actively maintaining the Prisma packages in nixpkgs, so I think we can remove him from here and spare him from unnecessary notifications, but I can double check with him if you'd prefer.
