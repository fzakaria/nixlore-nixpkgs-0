From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: prevent emitting warnings when including an extension that is enabled by default
Date: Thu, 12 Mar 2026 14:31:00 +0000
Message-ID: <491395.rc2925075503@nixpkgs.nixlore.dev>
In-Reply-To: <491395.rc2836368907@nixpkgs.nixlore.dev>
References: <491395@nixpkgs.nixlore.dev> <491395.rc2836368907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491395#discussion_r2925075503
X-GitHub-Login: drupol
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

Sorry for not replying in time. I will hopefully come back on this soon and I will let you know.
