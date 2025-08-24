From: "c4patino" <c4patino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ziptools: init at 0.1.0
Date: Sun, 24 Aug 2025 01:18:59 +0000
Message-ID: <436029.c3217527157@nixpkgs.nixlore.dev>
In-Reply-To: <436029@nixpkgs.nixlore.dev>
References: <436029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436029#issuecomment-3217527157
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ### `x86_64-darwin` (sandbox = true)
> > ❌ 1 package failed to build:
> > ```
> > * ziptools
> > ```
> 
> Huh, what was the error?

One of the zig tests in their test suite failed:
```
zig> 1984/2010 behavior.widening.test.float widening...FAIL (TestUnexpectedResult)
```
