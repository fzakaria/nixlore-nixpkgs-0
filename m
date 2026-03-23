From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hegel-ip-client: init at 0.1.4
Date: Mon, 23 Mar 2026 00:48:29 +0000
Message-ID: <502288.rc2972375925@nixpkgs.nixlore.dev>
In-Reply-To: <502288.rc2972143515@nixpkgs.nixlore.dev>
References: <502288@nixpkgs.nixlore.dev> <502288.rc2972143515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502288#discussion_r2972375925
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hegel-ip-client/default.nix b/pkgs/development/python-modules/hegel-ip-client/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "boazca";
> +    repo = "hegel-ip-client";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-IKOtZ6mxbFvH1cLT45j/OD3OzAwy6vmtdF584LS5M7A=";
> +  };
> +
> +  build-system = [ setuptools ];
> +

doCheck = false; # no tests
