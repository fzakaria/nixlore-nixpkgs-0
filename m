From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_redshift-1.12_failed_with_exit_code_1_after_=E2=8F=B1_10s_i?= =?utf-8?q?n_configurePhase?=
Date: Fri, 18 Jul 2025 11:27:39 +0000
Message-ID: <426342.c3089155862@nixpkgs.nixlore.dev>
In-Reply-To: <426342@nixpkgs.nixlore.dev>
References: <426342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426342#issuecomment-3089155862
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, after a PR is merged into master, it can take some time before it reaches the channels. Hydra needs to build the packages and run relevant tests first. You can track the status of the PR here: https://nixpk.gs/pr-tracker.html?pr=426135.
For more information about Nix channels and how they work, see: https://nixos.wiki/wiki/Nix_channels.
