From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inetutils: 2.6 -> 2.7, apply patches for CVE-2026-24061
Date: Fri, 06 Feb 2026 10:48:01 +0000
Message-ID: <482476.c3859649086@nixpkgs.nixlore.dev>
In-Reply-To: <482476@nixpkgs.nixlore.dev>
References: <482476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482476#issuecomment-3859649086
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is what broke build on *-darwin.  Probably on both branches, but we're going first with `staging-next-25.11` now:
https://hydra.nixos.org/build/320557018/nixlog/6/tail
