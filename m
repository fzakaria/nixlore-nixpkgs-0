From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking-interfaces: wlanInterfaces broken in 25.11
Date: Mon, 01 Dec 2025 12:00:30 +0000
Message-ID: <466730.c3596149360@nixpkgs.nixlore.dev>
In-Reply-To: <466730@nixpkgs.nixlore.dev>
References: <466730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466730#issuecomment-3596149360
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't bisected fully because there's an insane amount of rebuilds, but it looks like it was broken by systemd 258.

Yep, the cause is: https://github.com/systemd/systemd/commit/1707b41e7648dc2f43bf53f52112cc7092b988c6
