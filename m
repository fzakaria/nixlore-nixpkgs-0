From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: november 2025 releases
Date: Fri, 14 Nov 2025 20:01:11 +0000
Message-ID: <461246.c3534363915@nixpkgs.nixlore.dev>
In-Reply-To: <461246@nixpkgs.nixlore.dev>
References: <461246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461246#issuecomment-3534363915
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-461246-to-release-25.05 origin/release-25.05
cd .worktree/backport-461246-to-release-25.05
git switch --create backport-461246-to-release-25.05
git cherry-pick -x dd850b478b29e932702353bad1a03a1136468c7b d2d69c25b2e087e63091725c9463f9bf39f01bda 9cc88eb045232d359ef7232aca7b237ce4a1be70 99acf9463aefce9aeeeaae2b40cdb6b4661a17fd faaa1c14f2bd9299c94b62d26da26d78da4d9050 8762853331aa04aa1404eac1038284d537228ad5 1fd2c26a74447a122f5df56fedf7908972044914 634c1552b48d4ad3dc79692776c283661a1fd396 fed22e5148511b58b50fbe73b71952afc29adffc 9dc34de292bb4b55fbf5137fda4b188f7f83fdb6
```
