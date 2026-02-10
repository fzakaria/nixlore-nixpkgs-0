From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freenet-core: init at 0.1.118
Date: Tue, 10 Feb 2026 11:43:29 +0000
Message-ID: <489041.rc2787475026@nixpkgs.nixlore.dev>
In-Reply-To: <489041.patch.90b7a4915c2b@nixpkgs.nixlore.dev>
References: <489041@nixpkgs.nixlore.dev> <489041.patch.90b7a4915c2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489041#discussion_r2787475026
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freenet-core/package.nix b/pkgs/by-name/fr/freenet-core/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    pname = "freenet";
> +    inherit version;
> +    hash = "sha256-UGNNZ87thBKZ5XEFLpMtdaTv/wcG+IgU8wnMpovQ5yg=";
> +  };
> +
> +  cargoHash = "sha256-VflN0W1HigyEky6IzQEB88jyCWYsjaXi1VqDowRz8b4=";
> +
> +  doCheck = false;

Comment why checks are disabled would be nice
