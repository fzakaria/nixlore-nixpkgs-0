From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direwolf: include darwin and BSD deps
Date: Fri, 13 Mar 2026 19:15:16 +0000
Message-ID: <498631.rc2933289465@nixpkgs.nixlore.dev>
In-Reply-To: <498631.rc2915406526@nixpkgs.nixlore.dev>
References: <498631@nixpkgs.nixlore.dev> <498631.rc2915406526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498631#discussion_r2933289465
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/direwolf/package.nix b/pkgs/by-name/di/direwolf/package.nix
> @@ -3,16 +3,22 @@
>    stdenv,
>    fetchFromGitHub,
>    fetchpatch,
> -  cmake,
> +  avahi,
> +  avahiSupport ? false,

I disagree and Im preferring to omit it to keep the package to providing its core functionality.
