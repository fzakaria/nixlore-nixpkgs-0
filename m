From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thin-provisioning-tools: fix cross compilation
Date: Fri, 11 Sep 2026 04:14:56 +0000
Message-ID: <480539.c5629368539@nixpkgs.nixlore.dev>
In-Reply-To: <480539@nixpkgs.nixlore.dev>
References: <480539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480539#issuecomment-5629368539
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/558886 fixes target handling in `bindgenHook` and supersedes this PR. I verified `pkgsCross.riscv64.thin-provisioning-tools` with that change, so this PR can be closed.
