From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkeysnail: 0.4 -> HEAD
Date: Sun, 24 Aug 2025 23:08:08 +0000
Message-ID: <436599.rc2296845731@nixpkgs.nixlore.dev>
In-Reply-To: <436599.patch.b641fc81457c@nixpkgs.nixlore.dev>
References: <436599@nixpkgs.nixlore.dev> <436599.patch.b641fc81457c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436599#discussion_r2296845731
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xk/xkeysnail/package.nix b/pkgs/by-name/xk/xkeysnail/package.nix
> @@ -7,7 +7,7 @@
>  
>  python3Packages.buildPythonApplication {
>    pname = "xkeysnail";
> -  version = "0.4";
> +  version = "HEAD";

This should not be merged 😄 @bb2020 can you disable the updates instead?
