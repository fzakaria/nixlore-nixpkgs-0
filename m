From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.{tsme-test,acer-wmi-battery,msi-ec,mbp2018-bridge-drv}: restrict to x86
Date: Tue, 22 Sep 2026 17:15:14 +0000
Message-ID: <565822.c5780801410@nixpkgs.nixlore.dev>
In-Reply-To: <565822@nixpkgs.nixlore.dev>
References: <565822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565822#issuecomment-5780801410
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lynatic1337 that makes sense, i built it successfully locally against 6.18 but it fails on hydra against 7.2. i was thinking about marking as broken (also for mbp2018-bridge-drv) but i think i'd like to keep this pr constrained to just the arch changes
