From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjuice: init at 1.7.3
Date: Wed, 30 Sep 2026 11:42:00 +0000
Message-ID: <568371.rc4144175410@nixpkgs.nixlore.dev>
In-Reply-To: <568371.rc4144125927@nixpkgs.nixlore.dev>
References: <568371@nixpkgs.nixlore.dev> <568371.rc4144125927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568371#discussion_r4144175410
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

Good point. ~~Locally for development I was disabling which makes it use OpenSSL, which is nice if you are already using OpenSSL. I should make this an option though.~~
