From: "bestlem" <bestlem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direnv: disable checks on darwin
Date: Sun, 26 Apr 2026 07:51:39 +0000
Message-ID: <513081.c4321565621@nixpkgs.nixlore.dev>
In-Reply-To: <513081@nixpkgs.nixlore.dev>
References: <513081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513081#issuecomment-4321565621
X-GitHub-Login: bestlem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don’t like disabling checks on Darwin because of #208951.
> 
> If the result is an unusable binary that dies, I agree this doesn't make sense to push through. It's one thing if a test is flakey or not representative of real behavior, if the test hanging causing the build to fail is actually proving a regression that breaks the package... why would we hide that?

An issue here is that a broken (in that it will not build as tests fail) version of direnv is now already in nixpkgs-unstable thus the regression has occured already.
