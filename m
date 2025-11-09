From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: add option to disable STEP compression.
Date: Sun, 09 Nov 2025 13:43:26 +0000
Message-ID: <460055.rc2508042229@nixpkgs.nixlore.dev>
In-Reply-To: <460055.patch.5b6ebbcd364a@nixpkgs.nixlore.dev>
References: <460055@nixpkgs.nixlore.dev> <460055.patch.5b6ebbcd364a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460055#discussion_r2508042229
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kicad/package.nix b/pkgs/by-name/ki/kicad/package.nix
> @@ -23,6 +23,7 @@
>  
>    pname ? "kicad",
>    stable ? true,
> +  compressStep ? true,

Maybe link to the upstream (KiCAD) issue above this line?
