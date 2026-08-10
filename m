From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sparrow: 2.4.2 -> 2.5.3, fix native library loading, fix cross compilation
Date: Mon, 10 Aug 2026 02:59:19 +0000
Message-ID: <549066.c5235390269@nixpkgs.nixlore.dev>
In-Reply-To: <549066@nixpkgs.nixlore.dev>
References: <549066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549066#issuecomment-5235390269
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hatch01 Thanks for this PR. I was able to build and run on `aarch64-linux`. I did minimal testing (on Signet), but it seems to work.

Note: I was made a maintainer by the previous maintainer after I agreed to help test on `aarch64-linux`. When he resigned from being maintainer, I was left as the sole maintainer and I have not had time (obviously) to actually update the package.

Reviewing a build of Bitcoin wallet is scary business especially after last week. It's not like I have audited the full build and declared that it is safe. What is or should be our policy on reviewing something like Sparrow?

Should there be some kind of disclaimer to users? What level of build quality do we actually intend to provide here?
