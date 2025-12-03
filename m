From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ytui-music: 2.0.0-rc1 -> 2.0.0-rc1-unstable-2025-03-03 after unbreak
Date: Wed, 03 Dec 2025 09:17:34 +0000
Message-ID: <461301.c3605844571@nixpkgs.nixlore.dev>
In-Reply-To: <461301@nixpkgs.nixlore.dev>
References: <461301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461301#issuecomment-3605844571
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-461301-to-release-25.11 origin/release-25.11
cd .worktree/backport-461301-to-release-25.11
git switch --create backport-461301-to-release-25.11
git cherry-pick -x d81158d9dc2084cd0a0b176a3f52af90b583ddfe 3e5768e6ef996e4cbeb6ae40f368bf71c48f352f a078decbd4b49e1a515e3289b9a5e7e40d375a57 ab96539e5b00c8781b799bacb1e446e6f301713e db884abf41bb980ed7231b3e43953f47f96ca3db dab6f88dcf757fb3976f8b9dfc3efa70d2f41ff7 e4e8a84ed1d6380d997791090ea1ea3f260abd3b
```
