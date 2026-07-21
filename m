From: "dhogenson" <dhogenson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obscura: init at 0.1.10
Date: Tue, 21 Jul 2026 16:19:10 +0000
Message-ID: <514273.rc3623821498@nixpkgs.nixlore.dev>
In-Reply-To: <514273.rc3623624492@nixpkgs.nixlore.dev>
References: <514273@nixpkgs.nixlore.dev> <514273.rc3623624492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514273#discussion_r3623821498
X-GitHub-Login: dhogenson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obscura/librusty_v8.nix b/pkgs/by-name/ob/obscura/librusty_v8.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchurl,
> +}:
> +
> +let
> +  version = "137.3.0";

Maybe I could make it so that it doesnt get a prebuilt version of the librusty but build it from source instead? I was thinking that it the v8 engine takes a while to compile and I want to reduce that time, but if this is the perfered way of doing this, I am happy to change this.
