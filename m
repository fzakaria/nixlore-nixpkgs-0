From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh{,_hpn,_gssapi}: use PAM_RHOST patch from fedora
Date: Sun, 10 Aug 2025 13:52:52 +0000
Message-ID: <430737.c3172648473@nixpkgs.nixlore.dev>
In-Reply-To: <430737@nixpkgs.nixlore.dev>
References: <430737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430737#issuecomment-3172648473
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The patch looks simple enough (presumably, the timeout is for DNS resolution of "UNKNOWN")?

More generally, it's name resolution timeout, with the specifics depending on the resolver. For example DNS timeout with knot-resolver on an offline machine, or LLMNR timeout with systemd-resolved (unlike NXDOMAIN in DNS, due to its nature LLMNR can only fail with timeout).
