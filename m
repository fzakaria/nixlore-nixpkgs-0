From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] satochip-utils: init at 0.4.1
Date: Wed, 28 Oct 2026 17:22:41 +0000
Message-ID: <559720.rc4403837772@nixpkgs.nixlore.dev>
In-Reply-To: <559720.patch.0c81f4387d43@nixpkgs.nixlore.dev>
References: <559720@nixpkgs.nixlore.dev> <559720.patch.0c81f4387d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559720#discussion_r4403837772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycryptotools/default.nix b/pkgs/development/python-modules/pycryptotools/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "pycryptotools";
> +  version = "0.4.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Toporin";
> +    repo = "pybitcointools";
> +    rev = "v${version}";

We should use tag here
