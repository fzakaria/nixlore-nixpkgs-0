From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sncli: init at 0.4.4
Date: Thu, 24 Jul 2025 05:06:34 +0000
Message-ID: <427228.rc2227351933@nixpkgs.nixlore.dev>
In-Reply-To: <427228.patch.fd12678744fa@nixpkgs.nixlore.dev>
References: <427228@nixpkgs.nixlore.dev> <427228.patch.fd12678744fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427228#discussion_r2227351933
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simperium3/default.nix b/pkgs/development/python-modules/simperium3/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit pname version;
> +    hash = "0dyi2h0s3673kngns3rx8x7sv51bxi8dv0syv1gsssc8w5miif3q";
> +  };
> +
> +  dependencies = [
> +    requests
> +  ];
> +

No pythonImportsCheck ?

I think I already asked for it 2 times.
