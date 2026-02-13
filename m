From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_sif:_fix_updateScript_to_pick_a_0-unstable-?= =?utf-8?q?=E2=80=A6_version?=
Date: Fri, 13 Feb 2026 01:21:12 +0000
Message-ID: <489977.c3894297515@nixpkgs.nixlore.dev>
In-Reply-To: <489977@nixpkgs.nixlore.dev>
References: <489977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489977#issuecomment-3894297515
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vmfunc

Trying to get this to work with nix-update and not a custom one or unstableGitUpdater because nix-update handles updating the vendorHash *and* the source hash and it's a pain to do that otherwise.

Is it ok if it picks just the latest sha from main? doesn't seem possible to convince nix-update to pick latest tag + unstable date as version string.
