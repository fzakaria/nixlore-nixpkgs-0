From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antiword: 0.37 -> 0.37-unstable-2026-06-03
Date: Thu, 08 Oct 2026 16:17:59 +0000
Message-ID: <565374.rc4221452276@nixpkgs.nixlore.dev>
In-Reply-To: <565374.patch.1e3a70eacf67@nixpkgs.nixlore.dev>
References: <565374@nixpkgs.nixlore.dev> <565374.patch.1e3a70eacf67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565374#discussion_r4221452276
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antiword/package.nix b/pkgs/by-name/an/antiword/package.nix
> @@ -1,33 +1,35 @@
> [...]
> -    sed -i -e "s|/usr/local/bin|$out/bin|g" -e "s|/usr/share|$out/share|g" Makefile antiword.h
>      substituteInPlace Makefile --replace "gcc" '$(CC)'
>    '';
>  
>    patches = [ ./10_fix_buffer_overflow_wordole_c_CVE-2014-8123.patch ];
>  
>    makeFlags = [
>      "CC=${stdenv.cc.targetPrefix}cc"

```suggestion
```
