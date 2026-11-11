From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robotframework: 7.4.2 -> 7.5.1
Date: Wed, 11 Nov 2026 19:07:51 +0000
Message-ID: <586468.c6804842769@nixpkgs.nixlore.dev>
In-Reply-To: <586468@nixpkgs.nixlore.dev>
References: <586468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586468#issuecomment-6804842769
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Discovered that `test_with_detached_io_buffer` is failing due to an upstream python issue see: [python/cpython#160427](https://github.com/python/cpython/issues/160427)
> 
> I think this will have to be paused until [python/cpython#161450](https://github.com/python/cpython/pull/161450) & [python/cpython#161449](https://github.com/python/cpython/pull/161449) make it into a tag
> 
> Alternatively we could disable that test for now, what's your opinion?

Is it only the test that is affected, or will the issue show itself during normal usage?

I personally am in no rush to update robotframework, so I'll let others decide.
