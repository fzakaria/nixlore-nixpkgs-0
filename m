From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.albucore: 0.0.24 -> 0.2.4; python3Packages.albumentations: drop; python3Packages.albumentationx: init at 2.3.3; python3Packages.insightface: cleanup
Date: Sun, 19 Jul 2026 09:10:43 +0000
Message-ID: <543270.rc3610265372@nixpkgs.nixlore.dev>
In-Reply-To: <543270.patch.098b0771f3e9@nixpkgs.nixlore.dev>
References: <543270@nixpkgs.nixlore.dev> <543270.patch.098b0771f3e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543270#discussion_r3610265372
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/albucore/default.nix b/pkgs/development/python-modules/albucore/default.nix
> @@ -2,40 +2,54 @@
> [...]
> -  pythonRelaxDeps = [ "opencv-python" ];
> -
> -  build-system = [ setuptools ];
> +  build-system = [
> +    hatchling
> +  ];
>  
> +  # pythonRelaxDeps = [

remove ?
