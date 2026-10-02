From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] kanidm_1_9: mark as unsupported; kanidm_1_10: mark as unsupported
Date: Fri, 02 Oct 2026 12:47:11 +0000
Message-ID: <569432.c5952663785@nixpkgs.nixlore.dev>
In-Reply-To: <569432@nixpkgs.nixlore.dev>
References: <569432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569432#issuecomment-5952663785
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(The log says something about `fatal: could not fetch 7601a72038eb51918e004e1f0c728173fcc6122b from promisor remote`:
```
Auto-merging pkgs/top-level/release.nix
[backport-569179-to-release-26.05 ea912b721] kanidm_1_9: mark as unsupported
 Author: Tom Herbers <mail@tomherbers.de>
 Date: Thu Oct 1 23:03:57 2026 +0200
 2 files changed, 3 insertions(+), 1 deletion(-)
Auto-merging pkgs/top-level/release.nix
[backport-569179-to-release-26.05 fatal: remote error: upload-pack: not our ref 33b95a7cd3c848876a6b9d9f7b3734ff8bc063d5
fatal: could not fetch 7601a72038eb51918e004e1f0c728173fcc6122b from promisor remote
/usr/bin/git cherry-pick --abort
warning: You seem to have moved HEAD. Not rewinding, check your HEAD!
Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).
```
Not sure what that means: https://github.com/NixOS/nixpkgs/actions/runs/37007178601/job/110838091208 )
