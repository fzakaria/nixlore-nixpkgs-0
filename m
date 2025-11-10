From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Mon, 10 Nov 2025 17:14:12 +0000
Message-ID: <449939.c3512953329@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3512953329
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can someone build a custom kernel version providing the url and hash of a 6.17.x source - building the same way the 6.18rc was built - and test that version?
> If that kernel boots, it basically must be an issue with the way nixos builds the kernel.


I think that's exactly the right approach.
I started doing that a while ago.

Because I use the Linux Surface kernel, it wasn't that difficult, but my problem was that I also use ZFS and the latest `zfs_unstable` package in nixpkgs doesn't yet support 6.18.
