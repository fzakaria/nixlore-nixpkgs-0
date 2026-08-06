From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zmx: 0.6.0 -> 0.7.0
Date: Thu, 06 Aug 2026 01:14:46 +0000
Message-ID: <549665.c5199273323@nixpkgs.nixlore.dev>
In-Reply-To: <549665@nixpkgs.nixlore.dev>
References: <549665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549665#issuecomment-5199273323
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On MacOS I had to disable IPv6 in order to build (!) - seems like a bug upstream in Zig itself. After running `networksetup -setv6off Wi-Fi` build went through fine and I got the same help menu printing fine. If you're following along at home, run `networksetup -setv6automatic Wi-Fi` to turn it back on after building.
