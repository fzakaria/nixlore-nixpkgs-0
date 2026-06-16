From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Tue, 16 Jun 2026 23:20:16 +0000
Message-ID: <531887.rc3424580318@nixpkgs.nixlore.dev>
In-Reply-To: <531887.rc3412568202@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.rc3412568202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3424580318
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-015x/package.nix b/pkgs/by-name/st/stalwart-015x/package.nix
> @@ -0,0 +1,220 @@
> +{

I wonder if maybe we should just name it as stalwart_0_15 and as stalwart_0_16, and now mark stalwart as an alias to stalwart_0_15 that throws a warning or an error...
It wasn't like that before, and I consider it a mistake.
Stalwart is still unstable, and makes such dramatic breaking changes...
Because as is specified currently it would still be a pretty bad breaking change, not all people use nixos module as is.
