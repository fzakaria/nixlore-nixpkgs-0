From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] satochip-utils: init at 0.4.1
Date: Wed, 28 Oct 2026 17:25:49 +0000
Message-ID: <559720.rc4403869964@nixpkgs.nixlore.dev>
In-Reply-To: <559720.patch.11247584eca2@nixpkgs.nixlore.dev>
References: <559720@nixpkgs.nixlore.dev> <559720.patch.11247584eca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559720#discussion_r4403869964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satochip-utils/package.nix b/pkgs/by-name/sa/satochip-utils/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    pyscard
> +    tkinter
> +  ];
> +
> +  nativeBuildInputs = [
> +    copyDesktopItems
> +    imagemagick
> +    python3Packages.pythonRelaxDepsHook

that is in buildPythonpackage
