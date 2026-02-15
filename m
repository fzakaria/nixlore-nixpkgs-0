From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfakto: init at 0.16.0-beta.5
Date: Sun, 15 Feb 2026 11:30:39 +0000
Message-ID: <489818.rc2809075772@nixpkgs.nixlore.dev>
In-Reply-To: <489818.rc2809073101@nixpkgs.nixlore.dev>
References: <489818@nixpkgs.nixlore.dev> <489818.rc2809073101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489818#discussion_r2809075772
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfakto/package.nix b/pkgs/by-name/mf/mfakto/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  makeFlags = [
> +    "-C"
> +    "src"
> +    # Override needed for aarch64 support
> +    "CC=${stdenv.cc.targetPrefix}gcc"
> +    "CPP=${stdenv.cc.targetPrefix}g++"
> +    "LD=${stdenv.cc.targetPrefix}g++"
> +    "SHELL=${runtimeShell}"

It's mainly for `x86` just with `aarch64` support added
