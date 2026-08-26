From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patchutils: patch bash shebangs, add missing wrappers, enable parallel building
Date: Wed, 26 Aug 2026 21:10:39 +0000
Message-ID: <556821.rc3866755531@nixpkgs.nixlore.dev>
In-Reply-To: <556821.patch.692a41b69e1c@nixpkgs.nixlore.dev>
References: <556821@nixpkgs.nixlore.dev> <556821.patch.692a41b69e1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556821#discussion_r3866755531
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/patchutils/generic.nix b/pkgs/tools/text/patchutils/generic.nix
> @@ -3,60 +3,62 @@
>    stdenv,
>    fetchurl,
>    perl,
> +  bash,

I'd suggest `bash` -> `bashNonInteractive` here.
