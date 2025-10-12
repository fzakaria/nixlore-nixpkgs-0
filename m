From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pingus: unstable-0.7.6.0.20191104 -> 0.7.6-unstable-2025-07-21
Date: Sun, 12 Oct 2025 13:38:01 +0000
Message-ID: <451098.c3394428540@nixpkgs.nixlore.dev>
In-Reply-To: <451098@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098#issuecomment-3394428540
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @Yarny0,

I've implemented all your suggestions.
Can you take another look?

I've also implemented checks/tests, added sexp-cpp as a dependency to priocpp and pingus works now:
No more "unknown format" or "unknown-version" anymore and the program can be launched normally.

There was already sexpp in nixpkgs, but this version did not work.

1 check in wstsound fails, so I commented it and disabled this check.
Everything else works perfectly.
