From: "kyx0r" <kyx0r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextvi: init at 2.1
Date: Mon, 03 Nov 2025 12:10:30 +0000
Message-ID: <457879.c3480211967@nixpkgs.nixlore.dev>
In-Reply-To: <457879@nixpkgs.nixlore.dev>
References: <457879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457879#issuecomment-3480211967
X-GitHub-Login: kyx0r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @sikmir You may also want to install the manual which comes inside tagged releases. On KISS Linux, I install it as vi.1 and also symlink it to nextvi.1 so in the end it looks like this when installed:
> > /usr/share/man/man1/vi.1 /usr/share/man/man1/nextvi.1
> 
> I see, release branch differs from master, it has vi.1 and Makefile. So is it ok to use Makefile instead of cbuild.sh? And there are a lot of patches, should we care about it?

Release branch is an amalgamation of all branches, you could use the patches if you like what they do. Similarly you can use Makefile if that is preferred or any better.
