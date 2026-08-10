From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] harlequin: 2.6.0 -> 2.8.1
Date: Mon, 10 Aug 2026 01:18:29 +0000
Message-ID: <549681.rc3745968779@nixpkgs.nixlore.dev>
In-Reply-To: <549681.patch.edcfc8d6b6f5@nixpkgs.nixlore.dev>
References: <549681@nixpkgs.nixlore.dev> <549681.patch.edcfc8d6b6f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549681#discussion_r3745968779
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-textarea/default.nix b/pkgs/development/python-modules/textual-textarea/default.nix
> @@ -20,21 +20,22 @@
> [...]
>    };
>  
>    build-system = [ hatchling ];
>  
> -  pythonRelaxDeps = [
> -    "textual"
> -  ];
> +  # pythonRelaxDeps = [

Did you just want to remove this ?
