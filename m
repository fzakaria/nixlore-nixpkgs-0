From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yasr: fix build with gcc15
Date: Fri, 24 Apr 2026 11:27:21 +0000
Message-ID: <511186.rc3137369397@nixpkgs.nixlore.dev>
In-Reply-To: <511186.patch.a5789507f570@nixpkgs.nixlore.dev>
References: <511186@nixpkgs.nixlore.dev> <511186.patch.a5789507f570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511186#discussion_r3137369397
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yasr/package.nix b/pkgs/by-name/ya/yasr/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    stdenv,
>    fetchurl,
> +  fetchDebianPatch,

```suggestion
  fetchDebianPatch,
  makeWrapper,
  eflite,
```
