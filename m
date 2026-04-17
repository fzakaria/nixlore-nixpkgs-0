From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.{clipboard,yafg}: init
Date: Fri, 17 Apr 2026 21:02:45 +0000
Message-ID: <508938.rc3103236370@nixpkgs.nixlore.dev>
In-Reply-To: <508938.rc3102401817@nixpkgs.nixlore.dev>
References: <508938@nixpkgs.nixlore.dev> <508938.rc3102401817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508938#discussion_r3103236370
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/yafg/default.nix b/pkgs/by-name/ya/yazi/plugins/yafg/default.nix
> @@ -0,0 +1,23 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  mkYaziPlugin,
> +}:

I don't think those deps would propagate with the [current `mkYaziPlugin`](https://github.com/NixOS/nixpkgs/blob/672abebc3bec4a1cccdeb9fdeb739bbe4e4783dd/pkgs/by-name/ya/yazi/plugins/default.nix#L11-L70), would they?
