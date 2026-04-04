From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aviator: 1.8.1 -> 1.9.0
Date: Sat, 04 Apr 2026 20:53:36 +0000
Message-ID: <503942.rc3036037764@nixpkgs.nixlore.dev>
In-Reply-To: <503942.patch.a620e0d41a83@nixpkgs.nixlore.dev>
References: <503942@nixpkgs.nixlore.dev> <503942.patch.a620e0d41a83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503942#discussion_r3036037764
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/aviator/package.nix b/pkgs/by-name/av/aviator/package.nix
> @@ -2,31 +2,41 @@
> [...]
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-Oa4z8n+q7LKWMnwk+xj9UunzOa3ChaPBCTo828yYJGQ=";
> +    hash = "sha256-jqAGwPqxxCkBpSMebikdUGh54hlSLeqAyf7BOBtjiNA=";
>    };
>  
>    patches = [
> -    ./bump-golang-x-sys.patch
> +    ./fix-except-type.patch

this seems to be a change in expected behaviour, is there an upstream issue you can link to?
