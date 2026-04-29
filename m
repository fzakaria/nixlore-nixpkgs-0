From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron_41: allow Yarn 4.14 lockfile migration
Date: Wed, 29 Apr 2026 22:24:30 +0000
Message-ID: <514877.c4347967186@nixpkgs.nixlore.dev>
In-Reply-To: <514877@nixpkgs.nixlore.dev>
References: <514877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514877#issuecomment-4347967186
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split from #511735 so the shared `electron_41` change can be reviewed independently.

Local validation: `nix build -L --keep-going -f . electron_41` completed `yarnBerryConfigHook` and entered native Electron compilation; I stopped it after the Yarn/config migration phase was proven past the previous failure point.

nixpkgs-review-gha run: https://github.com/caniko/nixpkgs-review-gha/actions/runs/25137008815
