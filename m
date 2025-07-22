From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sncli: init at 0.4.4
Date: Tue, 22 Jul 2025 12:44:50 +0000
Message-ID: <427228.rc2222417774@nixpkgs.nixlore.dev>
In-Reply-To: <427228.patch.fd12678744fa@nixpkgs.nixlore.dev>
References: <427228@nixpkgs.nixlore.dev> <427228.patch.fd12678744fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427228#discussion_r2222417774
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simperium3/default.nix b/pkgs/development/python-modules/simperium3/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = python3Packages.fetchPypi {
> +    inherit pname version;
> +    hash = "0dyi2h0s3673kngns3rx8x7sv51bxi8dv0syv1gsssc8w5miif3q";
> +  };
> +
> +  dependencies = [
> +    python3Packages.requests

You cannot do that. `requests` should be passed as a top-level parameter. Have you looked at how other python packages were done as I mentioned already ?

Link: https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/python-modules
