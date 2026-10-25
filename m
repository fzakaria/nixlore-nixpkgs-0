From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.nspawn-interactive: use standard wait timeouts
Date: Sun, 25 Oct 2026 18:24:21 +0000
Message-ID: <578540.c6401431064@nixpkgs.nixlore.dev>
In-Reply-To: <578540@nixpkgs.nixlore.dev>
References: <578540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578540#issuecomment-6401431064
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproducible for me on my laptop in 3/10 runs, on another machine 1/10 runs (with `--cores 1`, but I'm not 100% sure if that made a difference). There's no special kernel configuration involved, both are running a stock NixOS kernel w/o any additional hardening. The load was never >75% while these tests were running.
