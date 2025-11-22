From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc-overlay: pad the mode when building the composefs dump
Date: Sat, 22 Nov 2025 16:49:35 +0000
Message-ID: <464031.c3566877848@nixpkgs.nixlore.dev>
In-Reply-To: <464031@nixpkgs.nixlore.dev>
References: <464031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464031#issuecomment-3566877848
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> >  A numeric mode is from one to four octal digits (0-7), derived by adding up the bits with values 4, 2, and 1. Omitted digits are assumed to be leading zeros.
> 
> from chmod(1)
> 
> I think just padding is fine as it's what the chmod command does (and thus what setup-etc.pl does as well).

Ok, let's go with simple padding then and only throw if we get more than 4 chars.
