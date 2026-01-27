From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-key-value-aio: drop pytest-xdist due to test crashes
Date: Tue, 27 Jan 2026 16:41:09 +0000
Message-ID: <484275.c3806248595@nixpkgs.nixlore.dev>
In-Reply-To: <484275@nixpkgs.nixlore.dev>
References: <484275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484275#issuecomment-3806248595
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still get crashing workers...
```
py-key-value-aio-aarch64-darwin> ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [  1%]
py-key-value-aio-aarch64-darwin> ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [  3%]
py-key-value-aio-aarch64-darwin> ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [  5%]
py-key-value-aio-aarch64-darwin> ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [  7%]
py-key-value-aio-aarch64-darwin> ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [  9%]
py-key-value-aio-aarch64-darwin> ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 11%]
py-key-value-aio-aarch64-darwin> ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 13%]
py-key-value-aio-aarch64-darwin> ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 15%]
py-key-value-aio-aarch64-darwin> ssssssssssssssssss.sssssssssssssssssssssssssssssssssssssssssssssssss.sss [ 17%]
py-key-value-aio-aarch64-darwin> ssssssssssssssssssssssssssssssssssssssss.ss...ssssssssssssssssssssssssss [ 19%]
py-key-value-aio-aarch64-darwin> ssssssssssssssssssssss.sssssssssssssssssssssssssssssssssssssssssssssssss [ 21%]
py-key-value-aio-aarch64-darwin> ssssssssssssssssss.sssssssssssssssssssssssssssssssssssssssssssss.sssssss [ 22%]
py-key-value-aio-aarch64-darwin> sssssssssssssssss.ssssssssssssssssssssssssssssssssssssssssssss.sssssssss [ 24%]
py-key-value-aio-aarch64-darwin> ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 26%]
py-key-value-aio-aarch64-darwin> sssssssssssssssssssss.ssssssssssssssssssssssssssssssssssssssssssssssssss [ 28%]
py-key-value-aio-aarch64-darwin> ssssssssssssssssssssssssssssssssssssssssssssssssssssssssss.sssssssssssss [ 30%]
py-key-value-aio-aarch64-darwin> ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 32%]
py-key-value-aio-aarch64-darwin> ssssssssssssssssssssssss.sssssssssssssssssssssssssssssssssssssssssssssss [ 34%]
py-key-value-aio-aarch64-darwin> ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 36%]
py-key-value-aio-aarch64-darwin> ssss.sssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 38%]
py-key-value-aio-aarch64-darwin> sssssssssssssssssssssssssssssssssssssssss.ssssssssssssssssssssssssssssss [ 40%]
py-key-value-aio-aarch64-darwin> ssssssssssss............................................................ [ 42%]
py-key-value-aio-aarch64-darwin> ..................................................................s..... [ 44%]
py-key-value-aio-aarch64-darwin> ........................................................................ [ 45%]
py-key-value-aio-aarch64-darwin> ............................s..................[gw0] node down: Not properly terminated
py-key-value-aio-aarch64-darwin> F
py-key-value-aio-aarch64-darwin> replacing crashed worker gw0
