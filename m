From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-cmake: 4.2.0 -> 5.0.0, gz-utils: 3.1.1 -> 4.0.0
Date: Sat, 06 Dec 2025 12:42:21 +0000
Message-ID: <467775.rc2594821334@nixpkgs.nixlore.dev>
In-Reply-To: <467775.patch.800e1a312920@nixpkgs.nixlore.dev>
References: <467775@nixpkgs.nixlore.dev> <467775.patch.800e1a312920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467775#discussion_r2594821334
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-utils/package.nix b/pkgs/by-name/gz/gz-utils/package.nix
> @@ -5,7 +5,7 @@
>  
>    # nativeBuildInputs
>    cmake,
> -  gz-cmake,
> +  gz-cmake4, # currently, gz-utils is dependent on gz-cmake4

Sorry, in my review, I didn't see that the hash of the package was not updated in this PR. Please try updating to the correct hash below:
``sha256-fZonC/o5CNHdK/R3IgEoo1llehy36MwvXPQCgFnP8Ls=``.

P.S. I left the comment here as I was unable to unresolve [our previous thread](https://github.com/NixOS/nixpkgs/pull/467775/files#r2594670646).
