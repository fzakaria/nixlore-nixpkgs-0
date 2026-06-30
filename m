From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsjtz: 2.7.0-rc7-1.48 -> 2.0.16
Date: Tue, 30 Jun 2026 18:44:29 +0000
Message-ID: <536652.rc3501094315@nixpkgs.nixlore.dev>
In-Reply-To: <536652.patch.54b83152fd5b@nixpkgs.nixlore.dev>
References: <536652@nixpkgs.nixlore.dev> <536652.patch.54b83152fd5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536652#discussion_r3501094315
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wsjtz/package.nix b/pkgs/by-name/ws/wsjtz/package.nix
> @@ -1,30 +1,29 @@
> [...]
>  
> -    # Source isn't available in Git.
> -    passthru = lib.removeAttrs old.passthru [ "updateScript" ];
> -
>      meta = {
>        description = "WSJT-X fork, primarily focused on automation and enhanced functionality";
> -      homepage = "https://sourceforge.net/projects/wsjt-z/";
> +      homepage = "https://github.com/sq9fve/wsjt-z";

verified
