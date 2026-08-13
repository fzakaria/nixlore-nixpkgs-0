From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltfs: init at 2.4.8.4-10522
Date: Thu, 13 Aug 2026 22:35:57 +0000
Message-ID: <509379.rc3779620819@nixpkgs.nixlore.dev>
In-Reply-To: <509379.patch.55967f022c34@nixpkgs.nixlore.dev>
References: <509379@nixpkgs.nixlore.dev> <509379.patch.55967f022c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509379#discussion_r3779620819
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/ltfs/package.nix b/pkgs/by-name/lt/ltfs/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    "--enable-fast"
> +  ];
> +
> +  meta = {
> +    description = "Reference implementation of the open-source tape filesystem standard ltfs";
> +    homepage = "https://github.com/LinearTapeFileSystem/ltfs";
> +    license = lib.licenses.bsd3;
> +    platforms = with lib.platforms; linux ++ darwin ++ freebsd ++ netbsd;

```suggestion
    platforms = lib.platforms.unix;
```
Seems like you have all the major players anyway (not a blocking change, but one you should consider).
