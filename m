From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Tue, 12 Aug 2025 17:08:00 +0000
Message-ID: <427944.c3180248372@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3180248372
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it not enough to [disable CK](https://github.com/pytorch/pytorch/blob/94b91a876327820a4bb6f5d39d156f13f2553ab6/docs/source/notes/hip.rst#enablingdisabling-rocm-composable-kernel) for these targets?

The flags you linked just went in this week as part of https://github.com/pytorch/pytorch/pull/152951 and aren't in 2.7.1. Prior to that I believe it fails without a CK generated config header even if CK ATTN is off and the ck4inductor backend isn't in use.
