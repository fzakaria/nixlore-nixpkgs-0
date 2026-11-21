From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitea-actions-runner: 3.1.0 -> 5.4.0
Date: Sat, 21 Nov 2026 18:09:35 +0000
Message-ID: <583690.rc4654227577@nixpkgs.nixlore.dev>
In-Reply-To: <583690.patch.67af094f4e66@nixpkgs.nixlore.dev>
References: <583690@nixpkgs.nixlore.dev> <583690.patch.67af094f4e66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583690#discussion_r4654227577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitea-actions-runner/package.nix b/pkgs/by-name/gi/gitea-actions-runner/package.nix
> @@ -1,26 +1,26 @@
>  {
>    lib,
>    fetchFromGitea,
> -  buildGoModule,
> +  buildGo127Module,

That is the default now and we can use buildGoModule again
