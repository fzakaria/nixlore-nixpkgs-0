From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: unpin old GCCs
Date: Sat, 16 Aug 2025 22:09:55 +0000
Message-ID: <434139.c3193934564@nixpkgs.nixlore.dev>
In-Reply-To: <434139@nixpkgs.nixlore.dev>
References: <434139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434139#issuecomment-3193934564
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve fixed `falcon` with a bump (it was already broken on Darwin and I don’t feel like putting more effort into a package that is evidently undermaintained both upstream and downstream, so I’ve just marked it broken there). `obliv-c` is not an easy case after all, so I have moved it out of this PR. `libsForQt5.kdev-python` is a preexisting failure (and due for removal anyway), `mathematica` is presumably because of the `requireFile`, and `driversi686Linux.amdvlk` looks like you just ran out of memory?

(Not sure about the discrepancy with @magentophon’s results, but I’d guess OOM again.)
