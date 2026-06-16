From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pingouin: init at 0.6.1
Date: Tue, 16 Jun 2026 09:30:16 +0000
Message-ID: <528779.rc3419583208@nixpkgs.nixlore.dev>
In-Reply-To: <528779.patch.45873f101e90@nixpkgs.nixlore.dev>
References: <528779@nixpkgs.nixlore.dev> <528779.patch.45873f101e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528779#discussion_r3419583208
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas-flavor/default.nix b/pkgs/development/python-modules/pandas-flavor/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "pandas-flavor";
> +  version = "0.8.1";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "pyjanitor-devs";
> +    repo = "pandas_flavor";
> +    rev = "v${finalAttrs.version}";

Use `tag` attribute instead.
