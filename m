From: "coolGi69" <coolGi69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vrcvideocacher: init at 2026.4.4
Date: Wed, 25 Mar 2026 13:34:01 +0000
Message-ID: <503358.rc2988269007@nixpkgs.nixlore.dev>
In-Reply-To: <503358.rc2988256358@nixpkgs.nixlore.dev>
References: <503358@nixpkgs.nixlore.dev> <503358.rc2988256358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503358#discussion_r2988269007
X-GitHub-Login: coolGi69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vr/vrcvideocacher/package.nix b/pkgs/by-name/vr/vrcvideocacher/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  dotnetCorePackages,
> +  fetchFromGitHub,
> +  lib,
> +  nix-update-script,
> +}:
> +buildDotnetModule rec {
> +  pname = "vrcvideocacher";
> +  version = "2026.3.14";

~~That's alright! Although, are you sure about this change?~~

(I sent this message before you realised at https://github.com/NixOS/nixpkgs/pull/503358#discussion_r2988263028)
