From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: 2.62.1 -> 2.63.1
Date: Wed, 13 May 2026 16:01:12 +0000
Message-ID: <519824.rc3235695556@nixpkgs.nixlore.dev>
In-Reply-To: <519824.rc3235685442@nixpkgs.nixlore.dev>
References: <519824@nixpkgs.nixlore.dev> <519824.rc3235685442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519824#discussion_r3235695556
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
> @@ -47,6 +48,7 @@
>    dbusSupport ? true,
>    flashfetchSupport ? false,
>    terminalSupport ? true,
> +  enlightenmentSupport ? true,

oops, good catch.
