From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: don't write net.ipv4.conf.all.forwarding=0
Date: Tue, 14 Apr 2026 10:43:57 +0000
Message-ID: <509648.c4243264040@nixpkgs.nixlore.dev>
In-Reply-To: <509648@nixpkgs.nixlore.dev>
References: <509648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509648#issuecomment-4243264040
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah if we can have an eval time warning or assertion for that, that would be great, but we have to be a bit careful about the implementation since there are aliases in sysctl, and because it may not always be so obvious which networkd options can cause sysctl writes.
