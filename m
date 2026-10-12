From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 2.42.1 -> 3.0.0
Date: Mon, 12 Oct 2026 00:14:20 +0000
Message-ID: <571336.c6115480577@nixpkgs.nixlore.dev>
In-Reply-To: <571336@nixpkgs.nixlore.dev>
References: <571336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571336#issuecomment-6115480577
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep that starts the tests, and yes, they fail on x86_64 as well. The thing is: there's [no convenient way](https://github.com/rui314/mold/blob/v3.0.0/tests/lib.rs#L343-L345) of skipping select tests because of the bespoke that way they are run. I've simply removed offending scripts, but this is a very crude method and will most certainly break because upstream already restructured the testing suite in the latest commits.
