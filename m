From: "implr" <implr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltfs: init at 2.4.9.1-10524
Date: Thu, 30 Jul 2026 08:40:32 +0000
Message-ID: <509379.rc3681260327@nixpkgs.nixlore.dev>
In-Reply-To: <509379.rc3666597881@nixpkgs.nixlore.dev>
References: <509379@nixpkgs.nixlore.dev> <509379.rc3666597881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509379#discussion_r3681260327
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260730084032.Oom6pn8z1L1xgileJ1tRwFF1a_08Xxe9IapYXdiTT0A@z>

> diff --git a/pkgs/by-name/lt/ltfs/package.nix b/pkgs/by-name/lt/ltfs/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  env.NIX_CFLAGS_COMPILE = "-Wno-declaration-after-statement";
> +
> +  meta = {
> +    description = "Reference implementation of the open-source tape filesystem standard ltfs";
> +    homepage = "https://github.com/LinearTapeFileSystem/ltfs";
> +    license = lib.licenses.bsd3;
> +    platforms = lib.platforms.linux;

Ah, OK then. Let's leave this like that for now, if I have some spare time later maybe I'll check freebsd.
