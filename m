From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diskonaut-ng: init at 0.13.2
Date: Wed, 31 Dec 2025 04:05:34 +0000
Message-ID: <465532.rc2654769695@nixpkgs.nixlore.dev>
In-Reply-To: <465532@nixpkgs.nixlore.dev>
References: <465532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465532#discussion_r2654769695
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diskonaut/package.nix b/pkgs/by-name/di/diskonaut/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "diskonaut";
> +  version = "0.13.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "neunenak";
> +    repo = "diskonaut";
> +    rev = version;
> +    sha256 = "1fvwmz941154rlsjbj80sa5r1m5c7ap9rbvynk8qyqli2nm6kzcz";

use `hash`
