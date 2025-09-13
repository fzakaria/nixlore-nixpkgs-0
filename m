From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmsx: patch view operator for gcc14+
Date: Sat, 13 Sep 2025 01:14:25 +0000
Message-ID: <442333.c3287324194@nixpkgs.nixlore.dev>
In-Reply-To: <442333@nixpkgs.nixlore.dev>
References: <442333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442333#issuecomment-3287324194
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Or just use the patch here: https://aur.archlinux.org/cgit/aur.git/tree/fix_view_operator.patch?h=openmsx
> 
> That's fair. I thought about that, but subjectively preferred swapping to older gcc over adding a patch file.

Building an extra gcc version is way way more expensive than adding a single line patch, and would in general, prevent us from removing older gcc versions, like, we've been stuck with gcc9 til a few weeks ago.
