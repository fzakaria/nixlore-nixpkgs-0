From: "bdim404" <bdim404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gamdl: init at 3.8.4
Date: Wed, 13 Aug 2025 04:30:53 +0000
Message-ID: <432872.rc2272039508@nixpkgs.nixlore.dev>
In-Reply-To: <432872.rc2271938787@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev> <432872.rc2271938787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872#discussion_r2272039508
X-GitHub-Login: bdim404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymp4/default.nix b/pkgs/development/python-modules/pymp4/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "pymp4";
> +  version = "1.4.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "beardypig";
> +    repo = "pymp4";
> +    rev = "v${version}";

So, shall we patch pymp4 together? I can't handle it.
