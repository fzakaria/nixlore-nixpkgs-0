From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.50.2 -> 3.50.4
Date: Mon, 01 Sep 2025 13:28:17 +0000
Message-ID: <426289.c3242381951@nixpkgs.nixlore.dev>
In-Reply-To: <426289@nixpkgs.nixlore.dev>
References: <426289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426289#issuecomment-3242381951
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, nice! I think the correct test name is `interrupt`. `interrupt-compat` seems to be a subtest of it. It fails for me just as good on `x86_64-linux` (on `tmpfs`, on a real filesystem it usually succeeds). I think it's a flaky test: it tries to SIGINT `make` itself.
