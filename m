From: "vmfunc" <vmfunc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_sif:_fix_updateScript_to_pick_a_0-unstable-?= =?utf-8?q?=E2=80=A6_version?=
Date: Fri, 13 Feb 2026 01:42:20 +0000
Message-ID: <489977.c3894354879@nixpkgs.nixlore.dev>
In-Reply-To: <489977@nixpkgs.nixlore.dev>
References: <489977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489977#issuecomment-3894354879
X-GitHub-Login: vmfunc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @vmfunc
>
> Trying to get this to work with nix-update and not a custom one or unstableGitUpdater because nix-update handles updating the vendorHash _and_ the source hash and it's a pain to do that otherwise.
>
> Is it ok if it picks just the latest sha from main? doesn't seem possible to convince nix-update to pick latest tag + unstable date as version string.

yes, seems okay to me. if you look at https://github.com/vmfunc/sif/commit/213fd47077fc19cb7f7b195429fe82da23ed41b3 i just added a fix so that not every commit gets released but only commits mentioning `v*`, which is a step closer to a possible release cycle in the future.

if anything we'll have something better than unstable in the future, so that seems like a good fix to me for now. thank you <3
