From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beetcamp: move beets dependency to `nativeBuildInputs`
Date: Wed, 24 Dec 2025 07:05:18 +0000
Message-ID: <473678.rc2644973412@nixpkgs.nixlore.dev>
In-Reply-To: <473678.patch.a50d2a7f7cca@nixpkgs.nixlore.dev>
References: <473678@nixpkgs.nixlore.dev> <473678.patch.a50d2a7f7cca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473678#discussion_r2644973412
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beetcamp/default.nix b/pkgs/development/python-modules/beetcamp/default.nix
> @@ -39,12 +39,15 @@ buildPythonPackage {
> [...]
>      packaging
>      pycountry
>    ];
>  
> +  nativeBuildInputs = [
> +    beets
> +  ];
> +

This change should be in a separate commit.
