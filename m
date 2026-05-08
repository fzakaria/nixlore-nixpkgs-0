From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspa: fix build with gcc 15
Date: Fri, 08 May 2026 11:51:50 +0000
Message-ID: <518001.c4406185859@nixpkgs.nixlore.dev>
In-Reply-To: <518001@nixpkgs.nixlore.dev>
References: <518001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518001#issuecomment-4406185859
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It requires `nixpkgs-review -a raspa.tests`, since `passthru.tests` are not recursed into during full evaluation.
