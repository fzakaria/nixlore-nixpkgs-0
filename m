From: "XBagon" <XBagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] huenicorn: init at 1.0.11
Date: Thu, 14 Aug 2025 14:16:39 +0000
Message-ID: <432136.rc2276770746@nixpkgs.nixlore.dev>
In-Reply-To: <432136.rc2264169608@nixpkgs.nixlore.dev>
References: <432136@nixpkgs.nixlore.dev> <432136.rc2264169608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432136#discussion_r2276770746
X-GitHub-Login: XBagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/huenicorn/package.nix b/pkgs/by-name/hu/huenicorn/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    libsepol
> +  ];
> +
> +  installPhase = ''
> +    mkdir $out/bin -p
> +    cp huenicorn $out/bin
> +  '';
> +

I do know a package I'm maintaining doesn't have the update-script explicitly set and still ryantm does its magic..
See for example #431472. 
that's why I was wondering if there is need to set the default one by hand.
