From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anarch-re: init at z2
Date: Sun, 12 Oct 2025 12:32:46 +0000
Message-ID: <429114.rc2423851175@nixpkgs.nixlore.dev>
In-Reply-To: <429114.patch.bcf99f206955@nixpkgs.nixlore.dev>
References: <429114@nixpkgs.nixlore.dev> <429114.patch.bcf99f206955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429114#discussion_r2423851175
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anarch-re/package.nix b/pkgs/by-name/an/anarch-re/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  dontConfigure = true;
> +
> +  makeFlags = [
> +    "EXE=${stdenv.hostPlatform.extensions.executable}"
> +    "PREFIX=${placeholder "out"}"
> +    "HOSTCC=$(CC_FOR_BUILD)"
> +    "VERSION_NUMBER=${finalAttrs.version}" # TODO: Remove when updating to z3

No longer needed
```suggestion
```
