From: "rocky-rose" <rocky-rose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Fri, 23 Oct 2026 08:50:51 +0000
Message-ID: <575192.c6361165794@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6361165794
X-GitHub-Login: rocky-rose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue with a driver package from the `broadcom_sta` family for my 2011 macBook Pro that I need for WiFi to work. Luckily, @iedame has written a workaround that works for me.

[The line of Rafael Ieda's (@iedame) pull request that worked for me](https://github.com/iedame/nixos-configs/blob/master/modules/nixos/family-laptop.nix#L264)
