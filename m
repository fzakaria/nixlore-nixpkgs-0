From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Wed, 27 Aug 2025 08:49:18 +0000
Message-ID: <431973.c3227342011@nixpkgs.nixlore.dev>
In-Reply-To: <431973@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#issuecomment-3227342011
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello, I don't know if this will help much, but I believe I have a working setup for pytorch 2.8.0 with ROCm.
>
> https://github.com/benjaminhottell/nix-rocm-pytorch
>
> I don't think all of the things I did were strictly necessary. But maybe some of the patches will help you. Feel free to take as little or as much from that repo as you wish :)

Thanks for proposing.
I'm currently block on a `setuptools` version issue:
```
ERROR Missing dependencies:
        setuptools<80.0,>=62.3.0
```
