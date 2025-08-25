From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.albucore: revert bump to fix albumentations
Date: Mon, 25 Aug 2025 04:46:55 +0000
Message-ID: <436666.rc2297106225@nixpkgs.nixlore.dev>
In-Reply-To: <436666.r3149893576@nixpkgs.nixlore.dev>
References: <436666@nixpkgs.nixlore.dev> <436666.r3149893576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436666#discussion_r2297106225
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/albumentations/default.nix b/pkgs/development/python-modules/albumentations/default.nix
> @@ -29,6 +29,17 @@
>    torchvision,
>  }:
>  
> +let
> +  albucore' = albucore.overridePythonAttrs rec {

Overriding Python dependencies is not allowed within `python3Packages`.
