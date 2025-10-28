From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] avogadro2: 1.101.0 -> 1.102.1
Date: Tue, 28 Oct 2025 23:56:41 +0000
Message-ID: <456472.rc2471383469@nixpkgs.nixlore.dev>
In-Reply-To: <456472.patch.2496dd621bfc@nixpkgs.nixlore.dev>
References: <456472@nixpkgs.nixlore.dev> <456472.patch.2496dd621bfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456472#discussion_r2471383469
X-GitHub-Login: markuskowa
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

Is that supposed to be in `nativeBuildInputs`?
