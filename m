From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tkinter-gl: build tkgl against correct tcl/tk version
Date: Sat, 24 Oct 2026 18:18:35 +0000
Message-ID: <577646.rc4368038544@nixpkgs.nixlore.dev>
In-Reply-To: <577646.patch.f318e6d3a0b4@nixpkgs.nixlore.dev>
References: <577646@nixpkgs.nixlore.dev> <577646.patch.f318e6d3a0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577646#discussion_r4368038544
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2657,6 +2656,7 @@ mapAliases {
>    tk-8_5 = throw "'tk-8_5' has been removed, as Tk 8.5 is end-of-life and nothing needed it any more"; # Added 2026-08-22
>    tkcvs = throw "'tkcvs' has been renamed to/replaced by 'tkrev'"; # Converted to throw 2025-10-27
>    tkgate = throw "'tkgate' has been removed as it is unmaintained"; # Added 2025-05-17
> +  tkgl = throw "'tkgl' has been renamed to/replaced by 'python3Packages.tkinter-gl.tkgl'"; # Added 2026-10-23

LGTM https://repology.org/project/tkgl/versions
