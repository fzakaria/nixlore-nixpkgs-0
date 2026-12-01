From: "brokenpip3" <brokenpip3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] bats.libraries: run tests, update bats-detik
Date: Tue, 01 Dec 2026 23:30:15 +0000
Message-ID: <564706.r6142096784@nixpkgs.nixlore.dev>
In-Reply-To: <564706@nixpkgs.nixlore.dev>
References: <564706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564706#pullrequestreview-6142096784
X-GitHub-Login: brokenpip3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! I only just spotted this PR. so sorry :(  I’m really excited to see upstream test coverage for the bats libraries in nixpkgs! thanks for taking care

I'm not a super expert but I have one suggestion for the test setup: could we keep the wrapper with all four libraries for the integration smoke test and give each upstream suite only the dependencies it needs? bats-assert and bats-file need bats-support, while the bats-support and bats-detik suites can use plain bats

ps I’ll also take care of removing the stray /tmp/toto3 debug write upstream in bats-detik since it's a leftovers
