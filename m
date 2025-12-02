From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htb-toolkit: 0-unstable-2025-03-15 -> 0-unstable-2025-08-12
Date: Tue, 02 Dec 2025 09:08:13 +0000
Message-ID: <436749.rc2580284746@nixpkgs.nixlore.dev>
In-Reply-To: <436749.rc2579579712@nixpkgs.nixlore.dev>
References: <436749@nixpkgs.nixlore.dev> <436749.rc2579579712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436749#discussion_r2580284746
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
> @@ -44,8 +45,6 @@ rustPlatform.buildRustPackage {
>    ];
>  
>    postPatch = ''
> -    substituteInPlace src/manage.rs \
> -      --replace-fail /usr/share/icons/htb-toolkit/ $out/share/icons/htb-toolkit/

The icons inside that folder are not intended for htb-toolkit itself. It is not for any .desktop item. That directory contains the icons that will be used on kando menu for the HTB machines and other tool items like VPN and machine management.
