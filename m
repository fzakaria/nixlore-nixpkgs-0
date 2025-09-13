From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld64: fix build with LLVM 21
Date: Sat, 13 Sep 2025 19:46:48 +0000
Message-ID: <430774.rc2346920010@nixpkgs.nixlore.dev>
In-Reply-To: <430774.rc2346910241@nixpkgs.nixlore.dev>
References: <430774@nixpkgs.nixlore.dev> <430774.rc2346910241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430774#discussion_r2346920010
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/patches/0010-Add-vendored-libtapi-to-the-ld64-build.patch b/pkgs/by-name/ld/ld64/patches/0010-Add-vendored-libtapi-to-the-ld64-build.patch
> @@ -50,9 +50,9 @@ index 0000000..9cd1dcc
> [...]
>  +    'llvm',
>  +    modules : [
> -+        'Demangle',
> -+        'TargetParser',
> -+        'TextAPI',
> ++        'demangle',
> ++        'targetparser',
> ++        'textapi',

IIRC, surprisingly, no. These seem to be the canonical names for `llvm-config(1)`. It worked with LLVM 19.
