From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.28.0 -> 1.47.0; goose-desktop: init at 1.47.0
Date: Wed, 29 Apr 2026 22:24:29 +0000
Message-ID: <511735.c4347967053@nixpkgs.nixlore.dev>
In-Reply-To: <511735@nixpkgs.nixlore.dev>
References: <511735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511735#issuecomment-4347967053
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed `9084272f7381` with the review cleanup and split the shared `electron_41` change out to #514877.

Local validation completed for this head:
- `nix build -f . goose-cli`
- `./result/bin/goose --version` -> `1.33.1`
- `nix build -L --keep-going -f . goose-desktop`
- `nix build --no-link --impure --expr '(import ./. {}).goose-desktop.tests.smoke'`\n- `./pkgs/by-name/go/goose-cli/update.sh` no-ops cleanly at `1.33.1`\n\nNew nixpkgs-review-gha run: https://github.com/caniko/nixpkgs-review-gha/actions/runs/25137006755
