From: "Zerodya" <Zerodya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-freeze: rename from hyprfreeze; 1.2.0 -> 2.0.2
Date: Fri, 24 Apr 2026 11:27:13 +0000
Message-ID: <508697.rc3137368886@nixpkgs.nixlore.dev>
In-Reply-To: <508697.rc3137268806@nixpkgs.nixlore.dev>
References: <508697@nixpkgs.nixlore.dev> <508697.rc3137268806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508697#discussion_r3137368886
X-GitHub-Login: Zerodya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-freeze/package.nix b/pkgs/by-name/wl/wl-freeze/package.nix
> @@ -10,33 +10,36 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "Zerodya";
> -    repo = "hyprfreeze";
> +    repo = "wl-freeze";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-omwAWBEnb14ZBux7bvXSJyi7FI1LZ5GaZFn46/bWJA4=";
> +    hash = "sha256-miyDiUN86Zy9RfVm1MefKrYihX4+bFv6Jr4Cl4GzGz8=";
>    };

Yes, good idea too.
