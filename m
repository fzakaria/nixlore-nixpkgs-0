From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clash-verge: TUN is blocked by nftables by default
Date: Thu, 08 Jan 2026 12:55:33 +0000
Message-ID: <477636.c3723757296@nixpkgs.nixlore.dev>
In-Reply-To: <477636@nixpkgs.nixlore.dev>
References: <477636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477636#issuecomment-3723757296
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched from iptables to nftables, the nftables ruleset is pretty much the same as yours, but even without the additional firewall settings you provided, TUN works fine.😵‍💫
Here's my nftables: https://pastebin.com/Ffi5ffKM
