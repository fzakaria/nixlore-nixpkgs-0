From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rassumfrassum: init at 0.3.3
Date: Sun, 14 Dec 2025 19:30:32 +0000
Message-ID: <470255.rc2617424267@nixpkgs.nixlore.dev>
In-Reply-To: <470255.rc2617330296@nixpkgs.nixlore.dev>
References: <470255@nixpkgs.nixlore.dev> <470255.rc2617330296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470255#discussion_r2617424267
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rassumfrassum/package.nix b/pkgs/by-name/ra/rassumfrassum/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "joaotavora";
> +    repo = "rassumfrassum";
> +    rev = "v${version}";
> +    hash = "sha256-fZr1GqvsGmvCnm2CnOiLj7Yyqs1HL4nxbQMDNWxKPT0=";
> +  };
> +
> +  build-system = [ python3Packages.setuptools ];
> +

`pythonImportsCheck` is irrelevant for an app, I think?  (and yes, totally overlooked the very existence of tests here...)
