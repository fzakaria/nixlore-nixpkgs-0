From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-switch: init at 3.8.3
Date: Tue, 31 Mar 2026 09:44:01 +0000
Message-ID: <474728.rc3014747450@nixpkgs.nixlore.dev>
In-Reply-To: <474728.patch.8a38b2e9f92f@nixpkgs.nixlore.dev>
References: <474728@nixpkgs.nixlore.dev> <474728.patch.8a38b2e9f92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474728#discussion_r3014747450
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +  pname = "cc-switch";
> +  version = "v3.8.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "farion1231";
> +    repo = "cc-switch";
> +    rev = "91deaf094e1593d16961968fcbfdac22c1205449";
> +    hash = "sha256-Lr59lr2Xfa5mhYSKHyXiff2KUnQKKOTuthsTF5TQoSY=";

v3.12.3 is now available: https://github.com/farion1231/cc-switch/releases/tag/v3.12.3

On the other hand, why is this not based on tag?
