From: "jsjeges" <jsjeges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emscripten: fix `-fwasm-exceptions` link failure
Date: Tue, 25 Aug 2026 22:03:34 +0000
Message-ID: <556385.c5417428084@nixpkgs.nixlore.dev>
In-Reply-To: <556385@nixpkgs.nixlore.dev>
References: <556385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556385#issuecomment-5417428084
X-GitHub-Login: jsjeges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @willcohen! Good idea.

I have [added a check ](https://github.com/NixOS/nixpkgs/pull/556385/changes#diff-5bd7a441106d6670e9cda3aace2ba5e0b5658f73dd2b4b1492ab490b6eb8ef9aR204-R214)in `installCheckPhase` asserting that the flag behaves as expected.

Please let me know if there is a better way to achieve this check, or if you had something else in mind!
