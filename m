From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write{,-bin}: update, add update script, and refactor
Date: Tue, 27 Jan 2026 19:07:51 +0000
Message-ID: <437318.rc2733446039@nixpkgs.nixlore.dev>
In-Reply-To: <437318.patch.c474db56e980@nixpkgs.nixlore.dev>
References: <437318@nixpkgs.nixlore.dev> <437318.patch.c474db56e980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437318#discussion_r2733446039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write-bin/package.nix b/pkgs/by-name/st/styluslabs-write-bin/package.nix
> @@ -1,80 +1,65 @@
> [...]
> +  src = fetchzip {
> +    url = "https://github.com/styluslabs/Write/releases/download/jan-2025/write-latest.tar.gz";
> +    hash = "sha256-aaScsqNLjGWm6XRifTey7x3dyYpRCkkjJyU7eHXN5Z4=";
>    };
>  
> -  sourceRoot = ".";
> +  buildInputs = [
> +    libsForQt5.qtbase # libQt5PrintSupport.so.5

Please remove those comments. All the packages contain many many more libraries and that list is not comprehensive or complete.
