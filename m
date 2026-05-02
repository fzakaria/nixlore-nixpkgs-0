From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex-acp: 0.9.2 -> 0.12.0
Date: Sat, 02 May 2026 05:05:05 +0000
Message-ID: <510691.c4363009904@nixpkgs.nixlore.dev>
In-Reply-To: <510691@nixpkgs.nixlore.dev>
References: <510691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510691#issuecomment-4363009904
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and pushed `5c8d88ee00c5` onto current `master` (`7911ee5c8ba4`).

Local validation on the rebased head:
- `nix fmt pkgs/by-name/co/codex-acp/package.nix pkgs/by-name/co/codex-acp/librusty_v8.nix`
- `bash -n pkgs/by-name/co/codex-acp/update.sh`
- `nix eval -f . codex-acp.passthru.updateScript`
- `CODEX_ACP_LATEST_VERSION_OVERRIDE=0.12.0 ./pkgs/by-name/co/codex-acp/update.sh`
- `git diff --check`
- `nix-build -A codex-acp`
- `./result/bin/codex-acp --help`

Fresh `nixpkgs-review-gha` run for this head is in progress: https://github.com/caniko/nixpkgs-review-gha/actions/runs/25244341394

@tlvince could you re-approve when you have a chance?
