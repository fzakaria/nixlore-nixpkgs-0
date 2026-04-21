From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jai-jail: init at 0.3
Date: Tue, 21 Apr 2026 15:37:31 +0000
Message-ID: <504873.rc3118626156@nixpkgs.nixlore.dev>
In-Reply-To: <504873.patch.8a642ae706d0@nixpkgs.nixlore.dev>
References: <504873@nixpkgs.nixlore.dev> <504873.patch.8a642ae706d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504873#discussion_r3118626156
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jai-jail/package.nix b/pkgs/by-name/ja/jai-jail/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pkg-config,
> +  pandoc,
> +  util-linux,
> +  acl,
> +}:
> +
> +gcc15Stdenv.mkDerivation (finalAttrs: {
> +  pname = "jai";

Should this not be `jai-jail`?


```suggestion
  pname = "jai-jail";
```
