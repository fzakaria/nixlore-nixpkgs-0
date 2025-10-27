From: "gunnihinn" <gunnihinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.asterix_decoder: init at 0.7.9
Date: Mon, 27 Oct 2025 20:42:26 +0000
Message-ID: <454494.rc2467022740@nixpkgs.nixlore.dev>
In-Reply-To: <454494.rc2453112894@nixpkgs.nixlore.dev>
References: <454494@nixpkgs.nixlore.dev> <454494.rc2453112894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454494#discussion_r2467022740
X-GitHub-Login: gunnihinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -986,6 +986,8 @@ self: super: with self; {
>  
>    asterisk-mbox = callPackage ../development/python-modules/asterisk-mbox { };
>  
> +  asterix_decoder = callPackage ../development/python-modules/asterix_decoder { };

Fixed.

Thanks for the comments!
