From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/virtualization/ec2: add IPv6 IMDS fetch capability
Date: Thu, 26 Mar 2026 22:27:03 +0000
Message-ID: <476897.c4138731290@nixpkgs.nixlore.dev>
In-Reply-To: <476897@nixpkgs.nixlore.dev>
References: <476897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476897#issuecomment-4138731290
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-476897-to-release-25.11 origin/release-25.11
cd .worktree/backport-476897-to-release-25.11
git switch --create backport-476897-to-release-25.11
git cherry-pick -x 2ef00e2d5266887d9db59394d5028332622b3c7e 81dce7843c69c2c42a337b2121ff8bcb6a657c13 c66b3b2d55c9fe88ec2d479c4a45d2cf125fb4d4 b1444cab3c34d726711512f1e7963d369dfda131 7494e88f866d89390daee3f39cc6666ce542c98f 4e9154173d7fccb7110ef642cc0a6a379643d6d3 aa80ef70bb0d1af6a799004bd619633495efa0e4 a35e3e977794dc75e66356e1a3e418097522634c 7e454277c3bdd1fd1c4daa09887a0e09b6d299ae cfaddae84dbca6b7b77d5f82b24d8dc86e25c901
```
