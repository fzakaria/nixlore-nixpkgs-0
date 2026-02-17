From: "sudo-mac" <sudo-mac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weathr: init at 1.4.0
Date: Tue, 17 Feb 2026 09:02:31 +0000
Message-ID: <489687.rc2815729544@nixpkgs.nixlore.dev>
In-Reply-To: <489687.rc2806285769@nixpkgs.nixlore.dev>
References: <489687@nixpkgs.nixlore.dev> <489687.rc2806285769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489687#discussion_r2815729544
X-GitHub-Login: sudo-mac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weathr/package.nix b/pkgs/by-name/we/weathr/package.nix
> @@ -0,0 +1,21 @@
> [...]
> +pkgs.rustPlatform.buildRustPackage {
> +  pname = "weathr";
> +  version = "1.2.3";
> +
> +  src = pkgs.fetchFromGitHub {
> +    owner = "veirt";
> +    repo = "weathr";
> +    rev = "v1.2.3";

Accidentally re-requested review. Please ignore
