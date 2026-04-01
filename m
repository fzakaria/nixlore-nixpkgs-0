From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygments: 2.19.2 -> 2.20.0
Date: Wed, 01 Apr 2026 00:11:58 +0000
Message-ID: <504914.c4166511336@nixpkgs.nixlore.dev>
In-Reply-To: <504914@nixpkgs.nixlore.dev>
References: <504914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504914#issuecomment-4166511336
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda, i think i found a flaky test in pytest-xdist?
```
4 workers [201 items]  m
..xx.....s...s.........x.......................x........................ [ 35%]
...............................x..........x.......................x...ss [ 71%]
.............s..............x.................xs..x......                [100%]
=========================== short test summary info ============================
```
It passed now
