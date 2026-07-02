From: "L1NC5" <L1NC5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmage: 1.4.58 -> 1.4.60
Date: Thu, 02 Jul 2026 20:45:28 +0000
Message-ID: <537931.c4870318781@nixpkgs.nixlore.dev>
In-Reply-To: <537931@nixpkgs.nixlore.dev>
References: <537931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537931#issuecomment-4870318781
X-GitHub-Login: L1NC5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### nixpkgs-review output:

```
--------- Impacted packages on 'x86_64-linux' ---------
1 package updated:
xmage (1.4.58-dev_2025-10-06_20-40 → 1.4.60-dev_2026-06-28_13-19)

$ nix-eval-jobs --workers 1 --max-memory-size 4096 --no-instantiate --extra-experimental-features 'nix-command no-url-literals' --nix-path 'nixpkgs=/home/l1nc5/.cache/nixpkgs-review/rev-35f3e189a453b61656021a7fb7d0262f38a07f37-1/nixpkgs nixpkgs-overlays=/tmp/nix-shell-105268-1438752362/tmpwqg1gwax' --no-allow-import-from-derivation --expr '(import /nix/store/985aacippcylvwhmma6rx6p3v4ddc4l4-nixpkgs-review-3.9.0/lib/python3.13/site-packages/nixpkgs_review/nix/evalAttrs.nix { attr-json = /tmp/nix-shell-105268-1438752362/tmpjo83uwro; })' --apply 'd: { inherit (d) exists broken; }'
warning: experimental feature 'no-url-literals' has been stabilized and renamed; use 'lint-url-literals = fatal' setting instead
$ nix build --file /nix/store/985aacippcylvwhmma6rx6p3v4ddc4l4-nixpkgs-review-3.9.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --extra-experimental-features 'nix-command no-url-literals' --nix-path 'nixpkgs=/home/l1nc5/.cache/nixpkgs-review/rev-35f3e189a453b61656021a7fb7d0262f38a07f37-1/nixpkgs nixpkgs-overlays=/tmp/nix-shell-105268-1438752362/tmpwqg1gwax' --no-allow-import-from-derivation --no-link --keep-going --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/l1nc5/.cache/nixpkgs-review/rev-35f3e189a453b61656021a7fb7d0262f38a07f37-1/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-105268-1438752362/tmpb932ey6a.nix --argstr attrs-path /home/l1nc5/.cache/nixpkgs-review/rev-35f3e189a453b61656021a7fb7d0262f38a07f37-1/attrs.nix
warning: experimental feature 'no-url-literals' has been stabilized and renamed; use 'lint-url-literals = fatal' setting instead
--------- Report for 'x86_64-linux' ---------
1 package built:
xmage

Logs can be found under:
[/home/l1nc5/.cache/nixpkgs-review/rev-35f3e189a453b61656021a7fb7d0262f38a07f37-1/logs](file:///home/l1nc5/.cache/nixpkgs-review/rev-35f3e189a453b61656021a7fb7d0262f38a07f37-1/logs)

$ /nix/store/zcmqxhnaxlj4npbcdgxn1yq0m3g8b4gw-nix-2.34.7/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/l1nc5/.cache/nixpkgs-review/rev-35f3e189a453b61656021a7fb7d0262f38a07f37-1/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-105268-1438752362/tmpb932ey6a.nix --argstr attrs-path /home/l1nc5/.cache/nixpkgs-review/rev-35f3e189a453b61656021a7fb7d0262f38a07f37-1/attrs.nix --nix-path 'nixpkgs=/home/l1nc5/.cache/nixpkgs-review/rev-35f3e189a453b61656021a7fb7d0262f38a07f37-1/nixpkgs nixpkgs-overlays=/tmp/nix-shell-105268-1438752362/tmpwqg1gwax' /nix/store/985aacippcylvwhmma6rx6p3v4ddc4l4-nixpkgs-review-3.9.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix

```
