From: "Swarsel" <Swarsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayfx-unwrapped: 0.5.3 -> 0.6, scenefx{,_0_4,_0_5}: drop 0.4, move to pkgs/by-name, make 0_5 an alias
Date: Wed, 12 Aug 2026 07:42:28 +0000
Message-ID: <549685.rc3764493725@nixpkgs.nixlore.dev>
In-Reply-To: <549685.patch.c2de1d88b5f5@nixpkgs.nixlore.dev>
References: <549685@nixpkgs.nixlore.dev> <549685.patch.c2de1d88b5f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549685#discussion_r3764493725
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swayfx-unwrapped/package.nix b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
> @@ -22,10 +22,10 @@
>    json_c,
>    libevdev,
>    scdoc,
> -  scenefx_0_4,
> +  scenefx_0_5,

```suggestion
  scenefx,
```

(and all other changes that follow from that)
