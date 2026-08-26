From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfire: update ecosystem to 0.11.0
Date: Wed, 26 Aug 2026 21:07:41 +0000
Message-ID: <492535.rc3866736996@nixpkgs.nixlore.dev>
In-Reply-To: <492535.patch.c4412d5c82d1@nixpkgs.nixlore.dev>
References: <492535@nixpkgs.nixlore.dev> <492535.patch.c4412d5c82d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492535#discussion_r3866736996
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9591,6 +9622,7 @@ with pkgs;
>      plugins = with wayfirePlugins; [
>        wcm
>        wf-shell
> +      pixdecor

I don't think we should add pixdecor as a default plugin.
