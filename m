From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamma-launcher: init at 2.5
Date: Sun, 03 Aug 2025 04:51:26 +0000
Message-ID: <430510.rc2249523806@nixpkgs.nixlore.dev>
In-Reply-To: <430510.rc2249501477@nixpkgs.nixlore.dev>
References: <430510@nixpkgs.nixlore.dev> <430510.rc2249501477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430510#discussion_r2249523806
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-unrar/default.nix b/pkgs/development/python-modules/python-unrar/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sha256 = "sha256-skRHpbkwJL5gDvglVmi6I6MPRRF2V3tpFVnqE1n30WQ=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  nativeCheckInputs = [ pytest ];

Ok, I was being dumb, not sure if the new version is the most 'proper' way, but it's working at least.
