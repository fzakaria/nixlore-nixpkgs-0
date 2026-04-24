From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nim: huge refactor of packages
Date: Fri, 24 Apr 2026 13:28:43 +0000
Message-ID: <496960.c4313551492@nixpkgs.nixlore.dev>
In-Reply-To: <496960@nixpkgs.nixlore.dev>
References: <496960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496960#issuecomment-4313551492
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI: 2.2.10 was released [nim-lang.org/blog/2026/04/24/nim-2210.html](https://nim-lang.org/blog/2026/04/24/nim-2210.html)

Again, this is best in followup. I will happily accept it into the nim updates.  I am just waiting for a merge/more reviews on this pr. As I will quote from @Sigmanificient from when I asked kindly if they could take a look at my pr in the unofficial discord: 
> yeah but
> it looks scarry
> I've done 30 lines of nim in my life? 
> How much packages in nim ?
> feature freeze it kinda soon

I asked again later on in the vc the response was:
> i think your pr is too scary


~~I might start spliting some of the changes like stdenv into a seperate pr just to help the merge process.~~ UPDATE: Split to help the merge process: https://github.com/NixOS/nixpkgs/pull/513302 and also the marking nim_lk as a seperate pr and combined some of the commits together.
