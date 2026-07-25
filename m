From: "JeppeToftlund" <JeppeToftlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gameconf: init at version 1.0.0
Date: Sat, 25 Jul 2026 11:14:47 +0000
Message-ID: <545202.rc3650087884@nixpkgs.nixlore.dev>
In-Reply-To: <545202.rc3649433402@nixpkgs.nixlore.dev>
References: <545202@nixpkgs.nixlore.dev> <545202.rc3649433402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545202#discussion_r3650087884
X-GitHub-Login: JeppeToftlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gameconf/package.nix b/pkgs/by-name/ga/gameconf/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-6K4s1dy9+kcw1SfduCsxYByK7buXa6cVDX/Xu9Dhifs=";
> +  };
> +
> +  nativeBuildInputs = [ zig.hook ];
> +
> +  zigBuildFlags = [
> +    "--system"
> +    "${callPackage ./deps.nix { }}"

Hopefully i understood you correctly i fixed it now :+1:
