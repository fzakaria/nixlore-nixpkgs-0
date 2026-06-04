From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cavezofphear: init at 0.6.2
Date: Thu, 04 Jun 2026 11:02:55 +0000
Message-ID: <446633.rc3355487047@nixpkgs.nixlore.dev>
In-Reply-To: <446633.patch.a04d83bdbea9@nixpkgs.nixlore.dev>
References: <446633@nixpkgs.nixlore.dev> <446633.patch.a04d83bdbea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446633#discussion_r3355487047
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cavezofphear/package.nix b/pkgs/by-name/ca/cavezofphear/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "AMDmi3";
> +    repo = "cavezofphear";
> +    tag = finalAttrs.version;
> +    hash = "sha256-SiwJJOwCsKtZPri+aBuuMvF0ZCmLECQzkX1U/B3GVPQ=";
> +  };
> +
> +  strictDeps = true;

Required for new packages
```suggestion
  strictDeps = true;
  __structuredAttrs = true;
```
