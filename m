From: "korken89" <korken89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wxpython_4_3: init at 4.3.2, kicad: use wxwidgets_3_3
Date: Wed, 14 Oct 2026 12:38:14 +0000
Message-ID: <573953.rc4270845189@nixpkgs.nixlore.dev>
In-Reply-To: <573953.rc4270731053@nixpkgs.nixlore.dev>
References: <573953@nixpkgs.nixlore.dev> <573953.rc4270731053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573953#discussion_r4270845189
X-GitHub-Login: korken89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -22807,6 +22801,10 @@ self: super: with self; {
>      wxGTK = pkgs.wxwidgets_3_2.override { withWebKit = true; };
>    };
>  
> +  wxpython_4_3 = callPackage ../development/python-modules/wxpython/4.3.nix {
> +    wxGTK = pkgs.wxwidgets_3_3;

Fixed!
