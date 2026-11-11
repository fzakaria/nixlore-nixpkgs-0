From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Wed, 11 Nov 2026 06:19:23 +0000
Message-ID: <569784.c6788676241@nixpkgs.nixlore.dev>
In-Reply-To: <569784@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#issuecomment-6788676241
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to also disable `tests/test_content_router_ml_stage_deadline.py::test_a_slow_call_cannot_be_admitted_against_a_budget_it_will_overrun` on Darwin, it times out roughly 3/4 times even when I build in isolation. Granted my Mac is not very beefy, but a time sensitive test is annoying nevertheless.
