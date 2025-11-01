From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electrum: fix building, update 4.6.0 -> 4.6.2
Date: Sat, 01 Nov 2025 11:24:42 +0000
Message-ID: <456881.c3476272375@nixpkgs.nixlore.dev>
In-Reply-To: <456881@nixpkgs.nixlore.dev>
References: <456881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456881#issuecomment-3476272375
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ecdsa package CVE is very unfortunate.

The hardware wallets python packages are using verify part of the library which is perfectly fine but we are removing lots of core functionality just because there is a potential issue with ecdsa signing which is not used from the package.
