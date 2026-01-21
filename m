From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] python314 failures
Date: Wed, 21 Jan 2026 19:41:33 +0000
Message-ID: <475732.c3780812207@nixpkgs.nixlore.dev>
In-Reply-To: <475732@nixpkgs.nixlore.dev>
References: <475732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475732#issuecomment-3780812207
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient 
I've checked the Hydra logs of packages that only had a 1 or 2 failures
The following seems to be false positives / have been fixed since:


coincurve
[x86_64-darwin](https://hydra.nixos.org/job/nixpkgs/unstable/python314Packages.coincurve.x86_64-darwin): spotted (failure) [318143637](https://hydra.nixos.org/build/318143637), latest (success): [318525584](https://hydra.nixos.org/build/318525584)

es-client
[x86_64-darwin](https://hydra.nixos.org/job/nixpkgs/unstable/python314Packages.es-client.x86_64-darwin): spotted (failure) [318147307](https://hydra.nixos.org/build/318147307), latest (success): [318526938](https://hydra.nixos.org/build/318526938)
[aarch64-darwin](https://hydra.nixos.org/job/nixpkgs/unstable/python314Packages.es-client.aarch64-darwin): spotted (failure) [318147305](https://hydra.nixos.org/build/318147305), latest (success): [318526939](https://hydra.nixos.org/build/318526939)

eth-bloom
[x86_64-darwin](https://hydra.nixos.org/job/nixpkgs/unstable/python314Packages.eth-bloom.x86_64-darwin): spotted (success) [318147388](https://hydra.nixos.org/build/318147388)

hypercorn
[x86_64-darwin](https://hydra.nixos.org/job/nixpkgs/unstable/python314Packages.hypercorn.x86_64-darwin): spotted (failure) [318150916](https://hydra.nixos.org/build/318150916), latest (success): [318528312](https://hydra.nixos.org/build/318528312)
[aarch64-darwin](https://hydra.nixos.org/job/nixpkgs/unstable/python314Packages.hypercorn.aarch64-darwin): spotted (failure) [318150907](https://hydra.nixos.org/build/318150907), latest (success): [318528308](https://hydra.nixos.org/build/318528308)

pytelegrambotapi
[x86_64-darwin](https://hydra.nixos.org/job/nixpkgs/unstable/python314Packages.pytelegrambotapi.x86_64-darwin): spotted (failure) [318164389](https://hydra.nixos.org/build/318164389), latest (success): [318533449](https://hydra.nixos.org/build/318533449)

pytorch-pfn-extras
[x86_64-linux](https://hydra.nixos.org/job/nixpkgs/unstable/python314Packages.pytorch-pfn-extras.x86_64-linux): spotted (failure) [318166048](https://hydra.nixos.org/build/318166048), latest (success): [318802826](https://hydra.nixos.org/build/318802826)
[aarch64-linux](https://hydra.nixos.org/job/nixpkgs/unstable/python314Packages.pytorch-pfn-extras.aarch64-linux): spotted (failure) [318166043](https://hydra.nixos.org/build/318166043), latest (success): [318802825](https://hydra.nixos.org/build/318802825)

simple-parsing
[x86_64-linux](https://hydra.nixos.org/job/nixpkgs/unstable/python314Packages.simple-parsing.x86_64-linux): spotted (failure) [318168717](https://hydra.nixos.org/build/318168717), latest (success): [319583136](https://hydra.nixos.org/build/319583136)
[aarch64-linux](https://hydra.nixos.org/job/nixpkgs/unstable/python314Packages.simple-parsing.aarch64-linux): spotted (failure) [318168716](https://hydra.nixos.org/build/318168716), latest (success): [319583135](https://hydra.nixos.org/build/319583135)

uvicorn-worker
[x86_64-darwin](https://hydra.nixos.org/job/nixpkgs/unstable/python314Packages.uvicorn-worker.x86_64-darwin): spotted (failure) [318173381](https://hydra.nixos.org/build/318173381), latest (success): [318536130](https://hydra.nixos.org/build/318536130)
