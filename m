From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snitch: init at 0.1.9
Date: Tue, 23 Dec 2025 18:15:35 +0000
Message-ID: <473592.rc2643942438@nixpkgs.nixlore.dev>
In-Reply-To: <473592.rc2643908448@nixpkgs.nixlore.dev>
References: <473592@nixpkgs.nixlore.dev> <473592.rc2643908448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473592#discussion_r2643942438
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snitch/package.nix b/pkgs/by-name/sn/snitch/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "snitch";
> +  version = "0.1.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "karol-broda";
> +    repo = "snitch";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-ZXVQN09vCwf2ZBaUJ8ugCvknYVutIJn0LvlHd/t01Dg=";

yes I did thank you! related: vendorhash did not change
