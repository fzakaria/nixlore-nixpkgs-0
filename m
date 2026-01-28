From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.bridges is broken
Date: Wed, 28 Jan 2026 21:31:43 +0000
Message-ID: <483785.c3814038351@nixpkgs.nixlore.dev>
In-Reply-To: <483785@nixpkgs.nixlore.dev>
References: <483785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483785#issuecomment-3814038351
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updating from unstable? Do you know the version to help bisecting?

~~Updating from the previous nixos-unstable, so about 3 days prior. Unfortunately even `git reflog` can't help me find the exact commit :'(~~

88d3861acdd3

> Offline as in? Can you ping the machine? Try ping ff02::1%br0, maybe the link is working but DHCP or IP address aren't configured.

I'm using static ipv4 addresses on my lan. It's offline as in no ping to the server, nor to anything else. As soon as I execute `sudo ip link set enp196s0 master br0` on the server, my secondary PC immediately resumes normal network / internet access.
