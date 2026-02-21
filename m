From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: prevent emitting warnings when including an extension that is enabled by default
Date: Sat, 21 Feb 2026 17:09:41 +0000
Message-ID: <491395.rc2836368907@nixpkgs.nixlore.dev>
In-Reply-To: <491395.patch.3a268dbb079a@nixpkgs.nixlore.dev>
References: <491395@nixpkgs.nixlore.dev> <491395.patch.3a268dbb079a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491395#discussion_r2836368907
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -730,9 +730,10 @@ lib.makeScope pkgs.newScope (
>              {
>                name = "xml";
>                buildInputs = [ libxml2 ];
> -              configureFlags = [
> -                "--enable-xml"
> -              ];

If this is included by default, why do we need this as extension in the first place though?
