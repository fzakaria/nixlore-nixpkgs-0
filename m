From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radicle-ci-broker: init at 0.21.0, radicle-native-ci: init at 0.11.1
Date: Sat, 11 Oct 2025 18:47:47 +0000
Message-ID: <436583.c3393584140@nixpkgs.nixlore.dev>
In-Reply-To: <436583@nixpkgs.nixlore.dev>
References: <436583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436583#issuecomment-3393584140
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-436583-to-release-25.05 origin/release-25.05
cd .worktree/backport-436583-to-release-25.05
git switch --create backport-436583-to-release-25.05
git cherry-pick -x 9a70845186c7b335de8e54e1962ab96b7ebe355d cd2090d9d12f9b0da4bf814d5166101dda3e038a acb76ed4d12d6e8f23067b64d31db71239be1c6f 125dc2330e845f7b4ee2ae768dfade114655bfba c88215b4a8b4a08251a849548ecbd49a305aafca
```
