From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibrePlugins: init
Date: Sat, 17 Jan 2026 21:09:21 +0000
Message-ID: <481145.rc2701578869@nixpkgs.nixlore.dev>
In-Reply-To: <481145.patch.55f25149b0ea@nixpkgs.nixlore.dev>
References: <481145@nixpkgs.nixlore.dev> <481145.patch.55f25149b0ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481145#discussion_r2701578869
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre-plugins/generated.json b/pkgs/applications/misc/calibre-plugins/generated.json
> @@ -0,0 +1,2950 @@
> [...]
> +  "homepage": "https://www.mobileread.com/forums/showthread.php?t=142708",
> +  "platforms": [
> +   "linux",
> +   "osx",
> +   "windows"
> +  ]
> + },
> + "APNX Generator": {

I am conflicted whether I should normalize plugins to the Nix standards (`apnx-generator`) or keep it as it is on the official site. On one side `calibrePlugins."APNX Generator"` is ugly, on the other side it is easier to find plugins if they are named exactly the same as on the official site.
