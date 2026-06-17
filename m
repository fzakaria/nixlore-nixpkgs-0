From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-bin: init at 2.3.0
Date: Wed, 17 Jun 2026 17:22:01 +0000
Message-ID: <532419.c4733360535@nixpkgs.nixlore.dev>
In-Reply-To: <532419@nixpkgs.nixlore.dev>
References: <532419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532419#issuecomment-4733360535
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there anything stopping you from building it from source?

@RossSmyth FWIW, this package is pretty tricky to build from source.  I was trying to look into it yesterday for [#53134](https://github.com/NixOS/nixpkgs/pull/531304).  Most of it is an NPM package but the server component builds with Go.  The part that is an NPM package has some dependencies that try to ping outside sources during the build, and also uses tons of packages with versions that are marked as "no longer supported" or "contain widely publicized security vulnerabilities, which have been fixed in the current version".  I'm not that familiar with the NPM ecosystem and how common things like that are.  That's not to say it can't be build from source, I just wanted to give some input.
