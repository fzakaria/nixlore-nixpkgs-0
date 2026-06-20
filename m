From: "grandjeanlab" <grandjeanlab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pingouin: init at 0.6.1
Date: Sat, 20 Jun 2026 11:05:35 +0000
Message-ID: <528779.rc3446072979@nixpkgs.nixlore.dev>
In-Reply-To: <528779.rc3419567501@nixpkgs.nixlore.dev>
References: <528779@nixpkgs.nixlore.dev> <528779.rc3419567501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528779#discussion_r3446072979
X-GitHub-Login: grandjeanlab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pingouin/default.nix b/pkgs/development/python-modules/pingouin/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-22nVAw6qbYwumwVJr/ZZD2HSpgD+9onnMe/hULjQHZI=";
> +  };
> +
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [
> +    setuptools

i tried without but it would not evaluate. I keep it for now
