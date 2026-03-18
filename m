From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Wed, 18 Mar 2026 21:30:32 +0000
Message-ID: <494583.c4085693711@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4085693711
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thank you very much for working on this! Since you seem to be already working on it I'll leave my hands off the issue for now. If there's any progress feel free to ping me and I'll cherry-pick your commits over (don't worry, I'll leave authorship intact, you'll get the credit ^^) so we can get this merged in one chunk.

Thanks! Feel free to cherry pick whatever makes sense. For the most part the two test commits on #500909 are ready. I tried running the tests rebased on top of this PR. It gets stuck on ceph-mgr missing python3. So I guess its nice to know we have test coverage for that.

Also started work on [a test suite to exercise the ceph upstream bundled systemd units](https://github.com/NixOS/nixpkgs/compare/master...josh:nixpkgs:ceph-tests-systemd). Though, this is probably less important to pull in right now as I think I'm the only one using this pet feature.
