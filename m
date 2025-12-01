From: "juliadin" <juliadin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvoice: init at 0-unstable-2025-09-19
Date: Mon, 01 Dec 2025 13:27:00 +0000
Message-ID: <466777.rc2577076116@nixpkgs.nixlore.dev>
In-Reply-To: <466777.rc2576697536@nixpkgs.nixlore.dev>
References: <466777@nixpkgs.nixlore.dev> <466777.rc2576697536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466777#discussion_r2577076116
X-GitHub-Login: juliadin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mv/mvoice/package.nix b/pkgs/by-name/mv/mvoice/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  src = pkgs.fetchFromGitHub {
> +    owner = "n7tae";
> +    repo = "mvoice";
> +    rev = "aef3662ee6ef86ecb10a71dd686ca41a067162c0";
> +    hash = "sha256-FosfD1949shlPXq594gdqodlXM3cGKpFi68tc+/YQ4g=";
> +  };
> +
> +  buildInputs = [

I will read up on the build inputs angain and get those in check. Thanks for the pointers on cross compilation, I will test that, too.
