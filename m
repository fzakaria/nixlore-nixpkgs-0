From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git*: test t7703-repack-geometric.sh is flaky?
Date: Wed, 11 Mar 2026 10:03:14 +0000
Message-ID: <498789.c4037977477@nixpkgs.nixlore.dev>
In-Reply-To: <498789@nixpkgs.nixlore.dev>
References: <498789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498789#issuecomment-4037977477
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it might be related to https://lore.kernel.org/git/20260224-b4-pks-maintenance-default-geometric-strategy-v2-1-8657338c6fa1@pks.im/ - that mentions that the new "geometric" maintenance strategy is racy and this is exactly why the test that causes problems for me was added.
