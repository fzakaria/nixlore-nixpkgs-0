From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprproxlock: 0.1.1 -> 0.1.2
Date: Fri, 28 Aug 2026 10:05:39 +0000
Message-ID: <557192.rc3879739773@nixpkgs.nixlore.dev>
In-Reply-To: <557192.rc3878015719@nixpkgs.nixlore.dev>
References: <557192@nixpkgs.nixlore.dev> <557192.rc3878015719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557192#discussion_r3879739773
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprproxlock/package.nix b/pkgs/by-name/hy/hyprproxlock/package.nix
> @@ -32,6 +32,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      dbus
>    ];
>  
> +  doCheck = false;

@Username404-59 @MiniHarinn is right, and apologies for getting `skipTests = true;` wrong. I think if you can make a separate commit before the update commit implementing @MiniHarinn's suggestion, then I'd be happy to approve.

You can use `git-rebase` to order it.
