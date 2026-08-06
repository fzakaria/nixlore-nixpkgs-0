From: "mugiwarix" <mugiwarix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] palera1n: init at 2.2.1-unstable-2026-01-17
Date: Thu, 06 Aug 2026 15:04:57 +0000
Message-ID: <499940.rc3729949727@nixpkgs.nixlore.dev>
In-Reply-To: <499940.rc2937573545@nixpkgs.nixlore.dev>
References: <499940@nixpkgs.nixlore.dev> <499940.rc2937573545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499940#discussion_r3729949727
X-GitHub-Login: mugiwarix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/palera1n/package.nix b/pkgs/by-name/pa/palera1n/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +    sha256 = "sha256-EWKaBuDXYzED5AcdJglhnenVJTQNvACMps8K10l7wRg=";
> +  };
> +  ramdisk = fetchurl {
> +    url = "https://cdn.nickchan.lol/palera1n/c-rewrite/deps/ramdisk.dmg";
> +    sha256 = "sha256-4ubbTpLGUk0KqRXBJP6WPW+mfefC+jO7jbnk7kVGa2w=";
> +  };
> +  binpack = fetchurl {
> +    url = "https://cdn.nickchan.lol/palera1n/c-rewrite/deps/binpack.dmg";

I put some archive.org links.
