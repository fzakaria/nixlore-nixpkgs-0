From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Julia_112-bin: 1.12.1 -> 1.12.3
Date: Wed, 10 Dec 2025 23:33:13 +0000
Message-ID: <464242.c3639373830@nixpkgs.nixlore.dev>
In-Reply-To: <464242@nixpkgs.nixlore.dev>
References: <464242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464242#issuecomment-3639373830
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anything blocking this PR? A lack of hardware for testing?

Source based julia failed with non-informative message when I tried the last time. Will try again tomorrow.

upd: fails with
```
make: *** [Makefile:86: julia-deps] Error 2
```
Verbosity doesn't seem to add much details, it fails after ca. 1 hour of building which doesn't help debugging as well.
