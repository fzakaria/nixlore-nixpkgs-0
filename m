From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sss: init at 2.9.7
Date: Fri, 26 Sep 2025 12:39:15 +0000
Message-ID: <443378.rc2382293067@nixpkgs.nixlore.dev>
In-Reply-To: <443378.rc2381801423@nixpkgs.nixlore.dev>
References: <443378@nixpkgs.nixlore.dev> <443378.rc2381801423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443378#discussion_r2382293067
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sss/default.nix b/pkgs/development/python-modules/sss/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  # tests
> +  pytestCheckHook,
> +}:
> +
> +let
> +  sssdForPython = sssd.override {
> +    python3 = python;

Hi,

Good question have do that for rebuild in 3.12 & 3.13.
By default is only 3.13 if not set that.

Best Regards
