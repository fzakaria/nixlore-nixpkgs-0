From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-if-email-exists: init at 0.11.7
Date: Sun, 30 Aug 2026 21:28:52 +0000
Message-ID: <558032.c5471368383@nixpkgs.nixlore.dev>
In-Reply-To: <558032@nixpkgs.nixlore.dev>
References: <558032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558032#issuecomment-5471368383
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Built and tested on x86_64-linux (NixOS, Nix 2.35.1) — builds cleanly, exit 0.

  The binary starts and `--help` renders the full usage without making any
  network calls, so the SMTP/DNS paths were not exercised here.

  One thing worth noting so nobody else has to go and check it: the built
  binary reports `check-if-email-exists-cli 0.11.6`, not `0.11.7`. That is
  upstream's own versioning — `cli/Cargo.toml` at tag `v0.11.7` still carries
  `version = "0.11.6"` — and not an artifact of this packaging. Flagging it
  only because the mismatch looks alarming at a glance.
