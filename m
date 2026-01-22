From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cgit-pink: remove
Date: Thu, 22 Jan 2026 10:46:40 +0000
Message-ID: <482339.rc2716342407@nixpkgs.nixlore.dev>
In-Reply-To: <482339.rc2713348306@nixpkgs.nixlore.dev>
References: <482339@nixpkgs.nixlore.dev> <482339.rc2713348306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482339#discussion_r2716342407
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/cgit/default.nix b/pkgs/applications/version-management/cgit/default.nix
> @@ -23,11 +40,91 @@ callPackage (import ./common.nix rec {
> [...]
> -  maintainers = with lib.maintainers; [ bjornfor ];
> -}) { }
> +  meta = {
> +    homepage = "https://git.zx2c4.com/cgit/about/";
> +    description = "Web frontend for git repositories";
> +    license = lib.licenses.gpl2;
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ bjornfor qyliss ];

Done!
