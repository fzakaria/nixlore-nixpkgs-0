From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firefox: make variant librewolf
Date: Wed, 10 Dec 2025 11:23:34 +0000
Message-ID: <467398.rc2606266026@nixpkgs.nixlore.dev>
In-Reply-To: <467398.patch.9085e0f99a45@nixpkgs.nixlore.dev>
References: <467398@nixpkgs.nixlore.dev> <467398.patch.9085e0f99a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467398#discussion_r2606266026
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/firefox.nix b/nixos/tests/firefox.nix
> @@ -18,7 +19,7 @@
>        imports = [ ./common/x11.nix ];
>        environment.systemPackages = [ pkgs.xdotool ];
>  
> -      programs.firefox = {
> +      programs."${firefoxModule}" = {

```suggestion
      programs.${firefoxModule} = {
```
