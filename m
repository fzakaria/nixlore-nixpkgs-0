From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnemosyne: use pyproject = true, clean up, fix locales
Date: Fri, 18 Jul 2025 16:57:21 +0000
Message-ID: <426440.rc2216497461@nixpkgs.nixlore.dev>
In-Reply-To: <426440.patch.f2c2c77abf8e@nixpkgs.nixlore.dev>
References: <426440@nixpkgs.nixlore.dev> <426440.patch.f2c2c77abf8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426440#discussion_r2216497461
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mn/mnemosyne/package.nix b/pkgs/by-name/mn/mnemosyne/package.nix
> @@ -1,49 +1,48 @@
> [...]
> -
>    # No tests/ directory in tarball
>    doCheck = false;
>  
> -  postInstall = ''
> -    mkdir -p $out/share/applications
> -    mv mnemosyne.desktop $out/share/applications
> -  '';

By fixing the installation logic above, this happens automatically.
