From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Apply patch to fix uninitialised memory & t8020 test on big-endian
Date: Wed, 07 Jan 2026 19:05:48 +0000
Message-ID: <477818.c3720341658@nixpkgs.nixlore.dev>
In-Reply-To: <477818@nixpkgs.nixlore.dev>
References: <477818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477818#issuecomment-3720341658
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit wary about just suppressing this test: if it's failing, it's failing for a reason. I don't object to having this in place as a temporary workaround, but I'd like someone who has a platform to reproduce the problem to be raising this with the upstream Git community too.

Having tests disabled indefinitely makes me sad; having tests disabled with a reference to wherever is tracking/discussing fixing things properly is far preferable from my perspective.
