From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers: drop inactive committers
Date: Tue, 09 Dec 2025 20:21:23 +0000
Message-ID: <467259.c3634112048@nixpkgs.nixlore.dev>
In-Reply-To: <467259@nixpkgs.nixlore.dev>
References: <467259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467259#issuecomment-3634112048
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-467259-to-release-25.05 origin/release-25.05
cd .worktree/backport-467259-to-release-25.05
git switch --create backport-467259-to-release-25.05
git cherry-pick -x de7ce5a9252264f890cc50c5d9a234218593fa37 53d55066d21c5c9f3179cbd5e63de091263ca311 c0ec79be1d73c97dfdb980ad36a82951292e3ee6 87ef698601fca2cfe46d463b53ba512efdefd5f9 29358c241752973a64484a4db01995b90d08b44a 4a305983c766a0454a94626f15740f01be7ffa97 965d33a150526fccc43cf2cf7b50e75448e1a36f 11e45413f5c81ac7a1f5ec95f30fcc81c05dca68 3b1e37dce8887648d21ff9149e880e7ac9bd7e7e 1bf401d37c8edec76d3118d7112a2e9bf4628a1a 20011978ff07a647f29144a5e66b2d9714bcf3f7 40beaf55c4592e451fe87cb9ba1f70bf873e5bf2
```
