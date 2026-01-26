From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.20.17 -> 9.20.18
Date: Mon, 26 Jan 2026 10:22:47 +0000
Message-ID: <482464.c3798857275@nixpkgs.nixlore.dev>
In-Reply-To: <482464@nixpkgs.nixlore.dev>
References: <482464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482464#issuecomment-3798857275
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

25.11 isn't trivial.  We have 9.20.15 in there, but I'd assume that updating within 9.20 should be fine.  Even Debian's stable-security does that (!)  Either way, currently we'd surely target `staging-next-25.11` with it.
