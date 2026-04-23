From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bravado: init at 12.0.1
Date: Thu, 23 Apr 2026 02:38:42 +0000
Message-ID: <511895.rc3128014947@nixpkgs.nixlore.dev>
In-Reply-To: <511895.patch.7f3c12488ccf@nixpkgs.nixlore.dev>
References: <511895@nixpkgs.nixlore.dev> <511895.patch.7f3c12488ccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511895#discussion_r3128014947
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bravado/default.nix b/pkgs/development/python-modules/bravado/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Yelp";
> +    repo = "bravado";
> +    rev = "v${version}";
> +    hash = "sha256-Bavi3RGysBs2OygGndPt2B7iT2WDaenTespvXGn3uyo=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
