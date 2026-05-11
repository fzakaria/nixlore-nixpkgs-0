From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.prefect: 3.5.0 -> 3.7.0
Date: Mon, 11 May 2026 08:18:29 +0000
Message-ID: <514306.c4418764948@nixpkgs.nixlore.dev>
In-Reply-To: <514306@nixpkgs.nixlore.dev>
References: <514306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514306#issuecomment-4418764948
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-514306-to-release-25.11 origin/release-25.11
cd .worktree/backport-514306-to-release-25.11
git switch --create backport-514306-to-release-25.11
git cherry-pick -x 95eb8bc485373baeea06ca8a64ff601ee88b5a6f 51d066a573feb4e68219fa58000a8f4c9a162fdb 4a5e26bc8315c579d3ff50bbbb030de708c52cb4 d5be99d65e2020960c1427541ad92235e7269ead ceeb4f09855d4dcd58be6d90875ac2267c11215b 71081b578dc79915ba20750d52108e754f2d9091 ba32be8d8973392554ac4e5e20f97fec98109c56 b323966ae803c7c4f497684cc5e5721acf42d836 c69e85dc55537c6ab63c517f6a22dc272604faf4
```
