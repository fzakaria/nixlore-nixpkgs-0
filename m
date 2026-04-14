From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: don't write net.ipv4.conf.all.forwarding=0
Date: Tue, 14 Apr 2026 05:53:39 +0000
Message-ID: <509648.c4241575525@nixpkgs.nixlore.dev>
In-Reply-To: <509648@nixpkgs.nixlore.dev>
References: <509648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509648#issuecomment-4241575525
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, it seems pretty arbitrary: there are many more networking sysctls and modules that may interfere with networkd.
Wouldn't it be better to order systemd-networkd after systemd-sysctl?
