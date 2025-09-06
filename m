From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: init at 1.0.3
Date: Sat, 06 Sep 2025 13:00:34 +0000
Message-ID: <440426.rc2327323296@nixpkgs.nixlore.dev>
In-Reply-To: <440426.r3192651147@nixpkgs.nixlore.dev>
References: <440426@nixpkgs.nixlore.dev> <440426.r3192651147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440426#discussion_r2327323296
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3950,6 +3950,10 @@ with pkgs;
>  
>    pinentry_mac = callPackage ../tools/security/pinentry/mac.nix { };
>  
> +  plakar = callPackage ../by-name/pl/plakar/package.nix {
> +    inherit buildGoModule;
> +  };
> +

I might be missing something, but I think this isn't necessary. What's the motivation to have this, @qbit?
