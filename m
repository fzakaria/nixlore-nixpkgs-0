From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: disable more flaky tests
Date: Sat, 20 Sep 2025 01:17:03 +0000
Message-ID: <443250.c3314352511@nixpkgs.nixlore.dev>
In-Reply-To: <443250@nixpkgs.nixlore.dev>
References: <443250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443250#issuecomment-3314352511
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be in favor of moving the tests to `passthru`. I routinely run into several of the same failures on my three x86_64-linux builders.
