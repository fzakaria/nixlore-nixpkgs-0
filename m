From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] avogadro2: 1.101.0 -> 1.102.1
Date: Wed, 29 Oct 2025 12:43:03 +0000
Message-ID: <456472.rc2472877225@nixpkgs.nixlore.dev>
In-Reply-To: <456472.rc2471383469@nixpkgs.nixlore.dev>
References: <456472@nixpkgs.nixlore.dev> <456472.rc2471383469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456472#discussion_r2472877225
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jkqtplotter/default.nix b/pkgs/development/libraries/jkqtplotter/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "JKQtPlotter";
> +    rev = "d243218119b1632987df26baea0d4bc6ccdee533";
> +    hash = "sha256-fLkZGl4LYr9zdGjxxhcU6IZkpXV/Sex4TC9DFPyw43M=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    qttools

Good point, no it needs to be in ``nativeBuildInputs`
