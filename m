From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl: require 'sys/ioctl.ph'; doesn't work
Date: Mon, 11 Aug 2025 03:27:34 +0000
Message-ID: <430927.c3173171399@nixpkgs.nixlore.dev>
In-Reply-To: <430927@nixpkgs.nixlore.dev>
References: <430927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430927#issuecomment-3173171399
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It sounds like a nice idea, but Is it possible to get `-a` to work?

Yes, there were some hoops to jump through because `h2ph -a` expects to be writing into `/usr/include`. I made a draft branch [rvl/nixpkgs/issue-430927-make-perl-headers](https://github.com/NixOS/nixpkgs/compare/master...rvl:nixpkgs:issue-430927-make-perl-headers) but I'm not interested in taking it any further myself because I don't know much about Perl packaging.
