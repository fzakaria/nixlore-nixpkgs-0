From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging-26.05] pcre2: 10.46 -> 10.48
Date: Wed, 09 Sep 2026 05:38:22 +0000
Message-ID: <560233.rc3964999531@nixpkgs.nixlore.dev>
In-Reply-To: <560233.patch.799a659feb97@nixpkgs.nixlore.dev>
References: <560233@nixpkgs.nixlore.dev> <560233.patch.799a659feb97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560233#discussion_r3964999531
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6830,8 +6830,6 @@ with pkgs;
>    # pcre32 seems unused
>    pcre-cpp = pcre.override { variant = "cpp"; };
>  
> -  pcre2 = callPackage ../development/libraries/pcre2 { };

Wait, this part is probably not suitable for backporting, right?
