From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter2: clean up, adopt & 6.40 -> 6.90-1
Date: Mon, 05 Jan 2026 18:06:51 +0000
Message-ID: <477193.rc2662377730@nixpkgs.nixlore.dev>
In-Reply-To: <477193.patch.0503f328ad15@nixpkgs.nixlore.dev>
References: <477193@nixpkgs.nixlore.dev> <477193.patch.0503f328ad15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477193#discussion_r2662377730
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cn/cnijfilter2/package.nix b/pkgs/by-name/cn/cnijfilter2/package.nix
> @@ -1,174 +1,155 @@
> [...]
> +      TS9000, TS9100, TS9180, TS9500, TS9580, XK50, XK60, XK70, XK80, XK90,
> +      XK100, XK110, XK120, XK130, XK140, XK500, XK510.
>      '';
> -    homepage = "https://hk.canon/en/support/0101048401/1";
> +    downloadPage = "https://hk.canon/en/support/0101281901";
>      license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ prince213 ];
>      platforms = [

is there a particular reason this wouldn't work on, let's say, riscv?

Else I'd suggest to just write `linux` here.
