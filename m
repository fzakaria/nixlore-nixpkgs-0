From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] canaille: 0.0.74 -> 0.2.1
Date: Tue, 28 Oct 2025 13:00:04 +0000
Message-ID: <456442.rc2469490269@nixpkgs.nixlore.dev>
In-Reply-To: <456442@nixpkgs.nixlore.dev>
References: <456442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456442#discussion_r2469490269
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-alembic/default.nix b/pkgs/development/python-modules/flask-alembic/default.nix
> @@ -25,6 +26,13 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/pallets-eco/flask-alembic/pull/50/commits/d99f5752be040a4ce34cf1bc20a21f2ed1eb42f7.patch";
> +      hash = "sha256-JzeRQRrKtCsBhU1N287MNYJfitOZd4PyXCbypAdNyDU=";
> +    })
> +  ];

Unmerged, so it should be vendored.
