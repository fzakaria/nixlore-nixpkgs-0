From: "koalalorenzo" <koalalorenzo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.11] direnv: build failure on darwin due to test-fish failure
Date: Wed, 08 Apr 2026 15:42:17 +0000
Message-ID: <507531.c4207523919@nixpkgs.nixlore.dev>
In-Reply-To: <507531@nixpkgs.nixlore.dev>
References: <507531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507531#issuecomment-4207523919
X-GitHub-Login: koalalorenzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 👋 I managed to temporarly fix the problem with an overlay disabling tests
> 
> _super.direnv.overrideAttrs (_: { doCheck = false; });

Sadly it did not work for me on Darwin :( direnv installs, but fish just `Killed: 9` :(
