From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjuice: init at 1.7.3
Date: Wed, 30 Sep 2026 11:46:55 +0000
Message-ID: <568371.rc4144221766@nixpkgs.nixlore.dev>
In-Reply-To: <568371.rc4144125927@nixpkgs.nixlore.dev>
References: <568371@nixpkgs.nixlore.dev> <568371.rc4144125927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568371#discussion_r4144221766
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libjuice/package.nix b/pkgs/by-name/li/libjuice/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +  ];
> +
> +  cmakeFlags = [
> +    "-DUSE_NETTLE=OFF"

Oops, got it confused with a different library... From libjuice documentation:

>## Dependencies
>None!
> Optionally, [Nettle](https://www.lysator.liu.se/~nisse/nettle/) can provide SHA1 and SHA256 algorithms instead of the internal implementation.

If nettle is disabled then there are no additional dependencies
