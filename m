From: "wenbin-liu" <wenbin-liu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add packages for seadrive-fuse, seadrive-gui
Date: Sun, 07 Dec 2025 12:52:36 +0000
Message-ID: <468353.rc2596288468@nixpkgs.nixlore.dev>
In-Reply-To: <468353.rc2596174110@nixpkgs.nixlore.dev>
References: <468353@nixpkgs.nixlore.dev> <468353.rc2596174110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468353#discussion_r2596288468
X-GitHub-Login: wenbin-liu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seadrive-fuse/package.nix b/pkgs/by-name/se/seadrive-fuse/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  nativeBuildInputs = [
> +    libwebsockets
> +    autoreconfHook
> +    vala
> +    fuse
> +    pkg-config
> +    python3
> +    python3.pkgs.wrapPython

Indeed, removed in later commit
