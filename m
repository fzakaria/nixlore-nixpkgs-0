From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsecurelock: make authproto_{pamtester,htacceess} optional
Date: Sat, 06 Jun 2026 16:33:34 +0000
Message-ID: <519515.rc3367841657@nixpkgs.nixlore.dev>
In-Reply-To: <519515.patch.92b1f62d02c7@nixpkgs.nixlore.dev>
References: <519515@nixpkgs.nixlore.dev> <519515.patch.92b1f62d02c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519515#discussion_r3367841657
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xs/xsecurelock/package.nix b/pkgs/by-name/xs/xsecurelock/package.nix
> @@ -22,6 +20,10 @@
>    xscreensaver ? null,
>    withDocs ? false,
>    pandoc ? null,
> +  withHtaccess ? false,
> +  apacheHttpd ? null,

I moved this down and made it `null` by default to mimic the `xscreensaver` and `pandoc` dependencies, but I'm not sure if that's conventional or just a quirk of this package.
