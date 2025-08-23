From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-cpp-python: 0.3.15 -> 0.3.16
Date: Sat, 23 Aug 2025 04:01:02 +0000
Message-ID: <435856.c3216218097@nixpkgs.nixlore.dev>
In-Reply-To: <435856@nixpkgs.nixlore.dev>
References: <435856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435856#issuecomment-3216218097
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `x86_64-darwin` test suite crash can be reproduced on the community builder machine. I couldn't reproduce it on my other Darwin machines though. I can confirm that the failure is present in 0.3.15 version as well, so nothing's wrong about this PR.

~~I've unvendorized llama-cpp from the python bindings here: https://github.com/NixOS/nixpkgs/pull/436070 and it seems to help with the test crash btw.~~ Nah still failing when builds land on the darwin community machine, for some reason.
