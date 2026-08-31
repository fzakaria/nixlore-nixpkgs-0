From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfire: update ecosystem to 0.11.0
Date: Mon, 31 Aug 2026 09:43:50 +0000
Message-ID: <492535.rc3893337552@nixpkgs.nixlore.dev>
In-Reply-To: <492535.rc3866736996@nixpkgs.nixlore.dev>
References: <492535@nixpkgs.nixlore.dev> <492535.rc3866736996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492535#discussion_r3893337552
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9591,6 +9622,7 @@ with pkgs;
>      plugins = with wayfirePlugins; [
>        wcm
>        wf-shell
> +      pixdecor

pixdecor is broken when building it from wayfire repo so i disabled it there
