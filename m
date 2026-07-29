From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: 15 -> 16
Date: Wed, 29 Jul 2026 23:11:11 +0000
Message-ID: <537781.c5124318366@nixpkgs.nixlore.dev>
In-Reply-To: <537781@nixpkgs.nixlore.dev>
References: <537781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537781#issuecomment-5124318366
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * [ ]   [`onnxruntime`](https://hydra.nixos.org/build/339249361) (78): TODO. channel blocker via firefox. looks like some folks from gentoo reported this upstream as [onnxruntime_provider_test test failure on 1.26.0 microsoft/onnxruntime#28664](https://github.com/microsoft/onnxruntime/issues/28664), potential thing there about protobuf ABI mismatch (but both seem to be building with C++20…).
> 
> cc maintainers: @puffnfresh @ck3d (and maybe @GaetanLepage even though you're not a maintainer). any chance any of y'all might know what's up with this? I've stared at this for a while without much luck. (if it's helpful for testing, all dependencies are cached for x86_64-linux on the `wip-gcc-16` branch of Nixpkgs.)

This is only failing on `staging`right?
