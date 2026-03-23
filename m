From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport staging-25.11] Various: Move to Qt6
Date: Mon, 23 Mar 2026 05:14:15 +0000
Message-ID: <500663.c4108064953@nixpkgs.nixlore.dev>
In-Reply-To: <500663@nixpkgs.nixlore.dev>
References: <500663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500663#issuecomment-4108064953
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we can backport spyder changes although that also includes its dependecies to work. The commits from this PR that need to be backported are: https://github.com/NixOS/nixpkgs/pull/500663/changes/09d80f97a23e15e2b299d5122d0c14247dd07c52, https://github.com/NixOS/nixpkgs/pull/500663/changes/3ee4b3ac865c554be3cc546627bb45117180befa, https://github.com/NixOS/nixpkgs/pull/500663/changes/3c2f2d778de90950ee0d62c55d9e5c6e9b66321a, https://github.com/NixOS/nixpkgs/pull/500663/changes/29f563a29c9071156270c0ff38582f98a894f501.
