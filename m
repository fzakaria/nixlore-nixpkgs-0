From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robotframework: 7.4.2 -> 7.5.1
Date: Thu, 12 Nov 2026 17:52:22 +0000
Message-ID: <586468.c6831512713@nixpkgs.nixlore.dev>
In-Reply-To: <586468@nixpkgs.nixlore.dev>
References: <586468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586468#issuecomment-6831512713
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Discovered that `test_with_detached_io_buffer` is failing due to an upstream python issue see: [python/cpython#160427](https://github.com/python/cpython/issues/160427)
> > I think this will have to be paused until [python/cpython#161450](https://github.com/python/cpython/pull/161450) & [python/cpython#161449](https://github.com/python/cpython/pull/161449) make it into a tag
> > Alternatively we could disable that test for now, what's your opinion?
> 
> Is it only the test that is affected, or will the issue show itself during normal usage?
> 
> I personally am in no rush to update robotframework, so I'll let others decide.

The currently broken derivation is causing 116 to fail to build. It appears that the upgrade will fix this.

We're in the push to fix major breakages before we ship a new stable release (~2 weeks). It would be a big help to land this in that time.
