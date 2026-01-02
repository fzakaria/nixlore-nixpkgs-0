From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Package.llm: build failure in tests
Date: Fri, 02 Jan 2026 16:45:41 +0000
Message-ID: <476258.c3705756905@nixpkgs.nixlore.dev>
In-Reply-To: <476258@nixpkgs.nixlore.dev>
References: <476258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476258#issuecomment-3705756905
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For bisecting, running the tests is not what is taking super long, but compiling perl and stuff. But I'm pretty sure that's not what you meant.

I would be super interested to learn how one can move the tests to their own derivation and use that to track down the root cause of a bug like that? Having the tests in their own derivation sounds super useful to cut down on build times if both the build and tests take long (in this case, just the tests seem to take long-ish (less than a minute on my machine).
