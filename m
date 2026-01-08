From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: nftables
Date: Thu, 08 Jan 2026 11:56:55 +0000
Message-ID: <478048.c3723542105@nixpkgs.nixlore.dev>
In-Reply-To: <478048@nixpkgs.nixlore.dev>
References: <478048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478048#issuecomment-3723542105
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like this was caused by the upstream `MAKE_STAMP` introduced in https://git.netfilter.org/nftables/commit/?id=64c07e38f0494093a399a68a31056f5866c4d705
