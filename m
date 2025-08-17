From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Sun, 17 Aug 2025 17:17:22 +0000
Message-ID: <428076.c3194522964@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3194522964
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 on this PR. Unfortunately this means people who where still reluctant to flakes, and that might be for good reasons get their stability guarantees on lib dropped. 

One the other hand i understand that backporting all fixes to 2.3 is also not long term maintainable. 

I like this because it finally frees up the use of 'nix-unit' for our eval tests. which hasnt been backported yet to 2.3 

So this inherently resolves the biggest blocker for my planned lib test migration. 😄
