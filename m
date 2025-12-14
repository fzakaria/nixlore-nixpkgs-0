From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Remove single-use trivial utility method
Date: Sun, 14 Dec 2025 17:01:46 +0000
Message-ID: <470477.c3651655624@nixpkgs.nixlore.dev>
In-Reply-To: <470477@nixpkgs.nixlore.dev>
References: <470477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470477#issuecomment-3651655624
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should have gone to staging-nixos.

I assume you're referring to [this](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-rebuilding-all-nixos-tests):

> Changes causing a rebuild of all NixOS tests get a special [10.rebuild-nixos-tests](https://github.com/NixOS/nixpkgs/issues?q=sort%3Aupdated-desc+state%3Aopen+label%3A10.rebuild-nixos-tests) label.

Sorry, I've missed some changes to CONTRIBUTING.md, and didn't know about it. But I'm also confused why a change which only affects one test is said to "[cause] a rebuild of all NixOS tests". Or does any change to the test framework cause a full test rebuild, no matter which code paths are affected?
