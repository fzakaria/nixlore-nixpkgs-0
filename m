From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] durdraw: init at 0.29.0
Date: Tue, 05 May 2026 19:45:25 +0000
Message-ID: <501816.rc3191121062@nixpkgs.nixlore.dev>
In-Reply-To: <501816.rc3106132204@nixpkgs.nixlore.dev>
References: <501816@nixpkgs.nixlore.dev> <501816.rc3106132204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501816#discussion_r3191121062
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/durdraw/package.nix b/pkgs/by-name/du/durdraw/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  };
> +
> +  build-system = with python3Packages; [
> +    setuptools
> +  ];
> +
> +  dependencies = with python3Packages; [
> +    pillow

it's a way better use-experience to include it, seeing as this is an application and not a library.
