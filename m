From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] aeroflare: init at 1.11.0
Date: Mon, 20 Jul 2026 16:58:26 +0000
Message-ID: <543567.rc3616034952@nixpkgs.nixlore.dev>
In-Reply-To: <543567.patch.aae71f663dbe@nixpkgs.nixlore.dev>
References: <543567@nixpkgs.nixlore.dev> <543567.patch.aae71f663dbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543567#discussion_r3616034952
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aeroflare/package.nix b/pkgs/by-name/ae/aeroflare/package.nix
> @@ -0,0 +1,43 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  pkgs,

```suggestion

```
We prefer to list each input individually (but this also seems to be unused).
