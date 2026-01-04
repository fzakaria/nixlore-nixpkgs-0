From: "queeup" <queeup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: restic: --no-cache option is not working
Date: Sun, 04 Jan 2026 21:35:13 +0000
Message-ID: <475016.c3708446617@nixpkgs.nixlore.dev>
In-Reply-To: <475016@nixpkgs.nixlore.dev>
References: <475016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475016#issuecomment-3708446617
X-GitHub-Login: queeup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes main directory created by systemd you are right, but because of `RESTIC_CACHE_DIR` environment set I think `--no-cache` option ignored.

> But it should probably be empty

Nope cache created on the second run.
