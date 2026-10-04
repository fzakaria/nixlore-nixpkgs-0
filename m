From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sun, 04 Oct 2026 01:24:19 +0000
Message-ID: <564752.c5975367780@nixpkgs.nixlore.dev>
In-Reply-To: <564752@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#issuecomment-5975367780
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much @SuperSandro2000 
Reworked per review: split into 3 commits (libtelio/libdrop now proper top-level packages with nixpkgs-update: no auto update, feature wiring separate), applied all suggestions. 
Lint / treefmt shows as failed but it's actually cancelled (stuck 15min then cancelled, no push after) — ran nix fmt --fail-on-change locally, 0 changes, so should be a CI flake rather than a real issue. i do not know why
Edit: it was restarted
