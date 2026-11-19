From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet: november 2026 releases
Date: Thu, 19 Nov 2026 18:11:40 +0000
Message-ID: <586420.c7017809103@nixpkgs.nixlore.dev>
In-Reply-To: <586420@nixpkgs.nixlore.dev>
References: <586420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586420#issuecomment-7017809103
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-586420-to-release-26.05 origin/release-26.05
cd .worktree/backport-586420-to-release-26.05
git switch --create backport-586420-to-release-26.05
git cherry-pick -x d4a0102d9f899ce22442e09e0d6f3797987054dc 0ac22351ec1efc4020e26fe7fa4f2b7c1dde2409 3b5052104d781ea7afee854c9a72b4e1087db677 1ef6c7810f461c2da286a7124e4bbe10a8299800 d0d80ceb4226de6636a86d194866f20dc7c14628 2be5306498be00de640533cee0113b8d218aca04 b79a57bc045c1f3753021ccba314ca47c742fa97 9d75ddd146e907bac91f85263bd345135f19c8be dd5eac284da32fabc04e4865fd6c753c32fb2460
```
