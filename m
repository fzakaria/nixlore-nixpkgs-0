From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sebaubuntu-libs: init at 1.5.0-unstable-2025-07-25
Date: Thu, 28 Aug 2025 18:38:03 +0000
Message-ID: <433029.c3234553283@nixpkgs.nixlore.dev>
In-Reply-To: <433029@nixpkgs.nixlore.dev>
References: <433029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433029#issuecomment-3234553283
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the readme suggests this is a personal project, not necessarily useful to others or advertised as such:
> > > A collection of code shared between my projects
> > > --https://github.com/sebaubuntu-python/sebaubuntu_libs/blob/master/README.md
> > 
> > 
> > the project has 4 stars on github.
> > is it really worth packaging?
> 
> Yes, it's used as a library in [dumpyara](https://github.com/sebaubuntu-python/dumpyara), a popular Android firmware dumping tool

Personally, I'd build it inside a `let` statement before building `dumpyara`, but there's precedent for having it stand alone (has PyPi releases, versioned and released independently, etc.)
