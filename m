From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canokey-qemu: 0-unstable-2023-06-06 -> 0-unstable-2026-03-24, unbreak
Date: Wed, 01 Apr 2026 22:20:12 +0000
Message-ID: <504226.rc3024946786@nixpkgs.nixlore.dev>
In-Reply-To: <504226.r4047394978@nixpkgs.nixlore.dev>
References: <504226@nixpkgs.nixlore.dev> <504226.r4047394978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504226#discussion_r3024946786
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
> @@ -90,7 +90,7 @@
>    liburing,
>    fuseSupport ? stdenv.hostPlatform.isLinux && !minimal,
>    fuse3,
> -  canokeySupport ? false,
> +  canokeySupport ? !minimal,

```suggestion
  canokeySupport ? false,
```

Requesting changes *only* for this, everything else looks good to me (for what it is) and passes locally.
