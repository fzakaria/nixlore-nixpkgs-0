From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] objfw: 1.3.2 -> 1.4.1; add an option for ssl support; enable darwin
Date: Thu, 11 Sep 2025 11:48:35 +0000
Message-ID: <441043.rc2340413786@nixpkgs.nixlore.dev>
In-Reply-To: <441043@nixpkgs.nixlore.dev>
References: <441043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441043#discussion_r2340413786
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
> @@ -3,20 +3,20 @@
> [...]
> -  src = fetchfossil {
> -    url = "https://objfw.nil.im/home";
> -    rev = "${finalAttrs.version}-release";
> -    hash = "sha256-cFYsiNG60FyDXAeiuBZn/u/1dEawVAxF7EDFBZRYt7w=";
> +  src = fetchgit {
> +    url = "https://git.nil.im/ObjFW/ObjFW";
> +    tag = "${finalAttrs.version}-release";
> +    hash = "sha256-XR0i8XEbWPIWRnfxtqOIrpAlM8DDiu/mvP63hvdDAK4=";

please use fetchFromGitea
