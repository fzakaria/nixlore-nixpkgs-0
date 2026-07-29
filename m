From: "implr" <implr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltfs: init at 2.4.9.1-10524
Date: Wed, 29 Jul 2026 23:34:00 +0000
Message-ID: <509379.rc3678746358@nixpkgs.nixlore.dev>
In-Reply-To: <509379.rc3666597881@nixpkgs.nixlore.dev>
References: <509379@nixpkgs.nixlore.dev> <509379.rc3666597881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509379#discussion_r3678746358
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260729233400.0j4G3Lhy3w3QzNV4wXwsW6v3cSwdEr_Mop7oO1KhkUU@z>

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

To be honest I haven't thought to test it on other platforms. I don't have access to a mac (much less to one with a SAS controller) either, but I could try freebsd in a VM later I guess.
