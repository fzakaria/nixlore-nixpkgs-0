From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-next-25.11] bind: 9.20.18 -> 9.20.21
Date: Wed, 01 Apr 2026 19:03:51 +0000
Message-ID: <505758.c4172347189@nixpkgs.nixlore.dev>
In-Reply-To: <505758@nixpkgs.nixlore.dev>
References: <505758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505758#issuecomment-4172347189
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bind.tests.withCheck` fails but that's not a regression in this PR.  The other `bind.tests` pass.  (x86_64-linux)
