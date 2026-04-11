From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/llama-cpp: add multi-instance support
Date: Sat, 11 Apr 2026 00:33:27 +0000
Message-ID: <488117.c4227468421@nixpkgs.nixlore.dev>
In-Reply-To: <488117@nixpkgs.nixlore.dev>
References: <488117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488117#issuecomment-4227468421
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty busy with work recently, but if you want to add me on linkedin or discord I'll see if there is time in the next few weeks.

If it is important for you to deploy to your own systems you can try adding multiple nixpkgs to your flake like so:

``` nix
    inputs = {
        # NixOS Packages
        nixpkgs.url         = "github:nixos/nixpkgs/nixos-unstable";
        #nixpkgs-master.url  = "github:nixos/nixpkgs/master";
        #nixpkgs-yuannan.url = "github:yuannan/nixpkgs";
     };
    ...
```

I do this when I need a package for my own system and it hasn't been merged yet.
