From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] balatro-mod-manager: init at 0.4.0
Date: Mon, 09 Feb 2026 20:49:23 +0000
Message-ID: <488158.rc2784467932@nixpkgs.nixlore.dev>
In-Reply-To: <488158.rc2778389454@nixpkgs.nixlore.dev>
References: <488158@nixpkgs.nixlore.dev> <488158.rc2778389454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488158#discussion_r2784467932
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro-mod-manager/package.nix b/pkgs/by-name/ba/balatro-mod-manager/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    outputHashMode = "recursive";
> +    outputHashAlgo = "sha256";
> +    outputHash = "sha256-97O4DrnjZO2mhSrCQz9xbcRCSaxMNNa4NaLNPlmecJg=";
> +  };
> +
> +  cargoHash = "sha256-TPZf4jtv/3mIpe6ASzPkIusQC/iPFpYN51XiiH6pkZc=";
> +
> +  doCheck = false;

Some tests is always better than no tests :+1:
