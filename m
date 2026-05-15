From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telemt: skip flaky tests
Date: Fri, 15 May 2026 10:33:20 +0000
Message-ID: <519998.c4459028291@nixpkgs.nixlore.dev>
In-Reply-To: <519998@nixpkgs.nixlore.dev>
References: <519998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519998#issuecomment-4459028291
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for your notes. 
I suggest either disable tests for macos or remove the darwin as supported target. I think some code may be hardwired to Linux's functions, but I am not sure about it. At least, tests are Linux-specific, e.g. test that checks `/tmp` directory path, whilst macos has it at `/private/tmp`.
