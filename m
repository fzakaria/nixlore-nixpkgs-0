From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Thu, 18 Jun 2026 07:17:31 +0000
Message-ID: <531887.rc3433877782@nixpkgs.nixlore.dev>
In-Reply-To: <531887.rc3412568202@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.rc3412568202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3433877782
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-015x/package.nix b/pkgs/by-name/st/stalwart-015x/package.nix
> @@ -0,0 +1,220 @@
> +{

@kanashimia 

> I wonder if maybe we should just name it as stalwart_0_15 and as stalwart_0_16, and now mark stalwart as an alias to stalwart_0_15 that throws a warning or an error...

Not a bad idea. Current approach was just following previous migration path when versions were incompatible.

If maintainers want to use this new approach with warning, let me know.

@happysalada @oddlama @Pandapip1 @onny
