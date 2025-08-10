From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micropython: 1.25.0 -> 1.26.0
Date: Sun, 10 Aug 2025 23:17:55 +0000
Message-ID: <432573.c3172959342@nixpkgs.nixlore.dev>
In-Reply-To: <432573@nixpkgs.nixlore.dev>
References: <432573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432573#issuecomment-3172959342
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just went ahead and disabled all the thread stress tests. I also disabled another flaky test which upstream has considered doing (select_poll_eintr). Of course the one you mention I see failing sometimes on my machine now.

For extra insurance I just built it five consecutive times on `aarch64-darwin` and the augmented test suite passed each time. So hopefully no more flakiness!
