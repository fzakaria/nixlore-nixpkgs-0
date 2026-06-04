From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.autologging: migrate to pyproject
Date: Thu, 04 Jun 2026 00:00:45 +0000
Message-ID: <527611.rc3352618718@nixpkgs.nixlore.dev>
In-Reply-To: <527611.patch.f3444495abae@nixpkgs.nixlore.dev>
References: <527611@nixpkgs.nixlore.dev> <527611.patch.f3444495abae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527611#discussion_r3352618718
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autologging/default.nix b/pkgs/development/python-modules/autologging/default.nix
> @@ -2,24 +2,27 @@
> [...]
> +    hash = "sha256-EXZZWE2Kq4z2IEb2gvjle1TZWLhXHHN/qL8Vwyk3+7Y=";
>      extension = "zip";
>    };
>  
> +  build-system = [ setuptools ];
> +
>    meta = {
>      homepage = "https://ninthtest.info/python-autologging/";

404 Not Found
nginx
