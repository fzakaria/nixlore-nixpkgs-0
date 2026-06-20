From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add integration test for verifying that cryptsetup luksSuspend correctly wipes the volume key from memory
Date: Sat, 20 Jun 2026 04:19:33 +0000
Message-ID: <532499.c4756431561@nixpkgs.nixlore.dev>
In-Reply-To: <532499@nixpkgs.nixlore.dev>
References: <532499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532499#issuecomment-4756431561
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, great work. What an interesting issue. I'm wondering if nixpkgs is the right place to maintain a test like this. On the one hand, the NixOS test framework is uniquely situated to do a complicated test of multiple OS components at once. But on the other hand, it's a maintenance cost for us when it's really a couple of upstream issues and should really be tested by upstreams (kernel, cryptsetup).

I think the code here looks good, and nice work tracking down the problem. I'm not saying this shouldn't be merged, just wondering about others' thoughts on the applicability within nixpkgs.
