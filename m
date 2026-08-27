From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patchutils: patch bash shebangs, add missing wrappers, enable parallel building
Date: Thu, 27 Aug 2026 09:05:58 +0000
Message-ID: <556821.rc3870297730@nixpkgs.nixlore.dev>
In-Reply-To: <556821.rc3866755531@nixpkgs.nixlore.dev>
References: <556821@nixpkgs.nixlore.dev> <556821.rc3866755531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556821#discussion_r3870297730
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/patchutils/generic.nix b/pkgs/tools/text/patchutils/generic.nix
> @@ -3,60 +3,62 @@
>    stdenv,
>    fetchurl,
>    perl,
> +  bash,

...I initially wrote that then changed it back, but I've utterly forgotten why I thought that was useful or necessary.
