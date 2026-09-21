From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tty-clock: 2.3-unstable-2021-04-07 -> 2.4
Date: Mon, 21 Sep 2026 18:20:26 +0000
Message-ID: <565586.rc4065108202@nixpkgs.nixlore.dev>
In-Reply-To: <565586.patch.fdfa481a982b@nixpkgs.nixlore.dev>
References: <565586@nixpkgs.nixlore.dev> <565586.patch.fdfa481a982b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565586#discussion_r4065108202
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tty-clock/package.nix b/pkgs/by-name/tt/tty-clock/package.nix
> @@ -2,32 +2,23 @@
> [...]
> -    owner = "xorg62";
> +    owner = "SkyNixty";
>      repo = "tty-clock";
> -    # Use unreleased version to pull in fix for ncurses-6.3
> -    rev = "9e00c32098524c30dac4dab701f7e33f8bc7c880";
> -    sha256 = "14jrzz06jr29887bxgad1x6kd26c2fnqrc26864wqm3838fpcqw0";
> +    # Use SkyNixty's fork as its more up to date
> +    rev = "v2.4";

Shouldn't we prefer `tag` when possible, and could we bind the tag to the derivation version ?

```suggestion
    tag = "v${version}";
```

(Not tested, but you get the idea 🙂 .)
