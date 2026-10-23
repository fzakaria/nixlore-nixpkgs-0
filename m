From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-resolver_6: 6.5.0 -> 6.5.1
Date: Fri, 23 Oct 2026 05:12:59 +0000
Message-ID: <577245.c6357927568@nixpkgs.nixlore.dev>
In-Reply-To: <577245@nixpkgs.nixlore.dev>
References: <577245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577245#issuecomment-6357927568
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still, it would be better to fix them.  Maybe just `__darwinAllowLocalNetworking = true;` on some places?   I just don't have a testing setup for this at hand (darwin with such sandboxing).
