From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grimoire-deadlock: init at 1.35.1
Date: Mon, 19 Oct 2026 21:10:56 +0000
Message-ID: <519608.rc4318910101@nixpkgs.nixlore.dev>
In-Reply-To: <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
References: <519608@nixpkgs.nixlore.dev> <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519608#discussion_r4318910101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimoire-deadlock/package.nix b/pkgs/by-name/gr/grimoire-deadlock/package.nix
> @@ -0,0 +1,199 @@
> [...]
> +    repo = "grimoire";
> +    tag = "v1.32.0";
> +    hash = "sha256-246kcTaJ86I1vDgKnQ0DkypGBzFGoRv7eopmwXxmlJY=";
> +  };
> +  social-src = fetchFromGitHub {
> +    owner = "Slush97";
> +    repo = "grimoire-social";
> +    rev = "b5811d361450ebe8d863276392ad387a31d8295b";

Can we check with a short shellscript line if this still matches?
