From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] en-croissant: 0.11.1 -> 0.12.2
Date: Sun, 25 Jan 2026 11:20:11 +0000
Message-ID: <483350.rc2725391412@nixpkgs.nixlore.dev>
In-Reply-To: <483350.patch.3e0b8a1bf306@nixpkgs.nixlore.dev>
References: <483350@nixpkgs.nixlore.dev> <483350.patch.3e0b8a1bf306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483350#discussion_r2725391412
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/en-croissant/package.nix b/pkgs/by-name/en/en-croissant/package.nix
> @@ -4,66 +4,80 @@
> [...]
> -    libsoup_2_4
> -    # webkitgtk_4_0
> +    webkitgtk_4_1
>      gst_all_1.gstreamer
>      gst_all_1.gst-plugins-base
> -    gst_all_1.gst-plugins-bad
>      gst_all_1.gst-plugins-good
> +    gst_all_1.gst-plugins-bad

How come the ordering changed? Is this an ordering that makes more sense than sorting them alphabetically?
