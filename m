From: "hrrs01" <hrrs01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urdf-viz: init at 0.46.1
Date: Sat, 13 Dec 2025 12:11:44 +0000
Message-ID: <470290.rc2616271947@nixpkgs.nixlore.dev>
In-Reply-To: <470290.rc2616134004@nixpkgs.nixlore.dev>
References: <470290@nixpkgs.nixlore.dev> <470290.rc2616134004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470290#discussion_r2616271947
X-GitHub-Login: hrrs01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/urdf-viz/package.nix b/pkgs/by-name/ur/urdf-viz/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  '';
> +  cargoLock =
> +    let
> +      fixupLockFile = path: (builtins.readFile path);
> +    in
> +    {
> +      lockFileContents = fixupLockFile ./Cargo.lock;
> +    };

I'll leave it like this, for no other reason than that it is the pattern I have been using personally, and the way I would prefer to maintain it.
