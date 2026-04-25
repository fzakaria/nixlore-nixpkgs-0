From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direnv: disable checks on darwin
Date: Sat, 25 Apr 2026 14:29:13 +0000
Message-ID: <513081.c4319828525@nixpkgs.nixlore.dev>
In-Reply-To: <513081@nixpkgs.nixlore.dev>
References: <513081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513081#issuecomment-4319828525
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t like disabling checks on Darwin because of #208951.

If the result is an unusable binary that dies, I agree this doesn't make sense to push through. It's one thing if a test is flakey or not representative of real behavior, if the test hanging causing the build to fail is actually proving a regression that breaks the package... why would we hide that?
