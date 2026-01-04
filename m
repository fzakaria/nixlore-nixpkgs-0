From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mlterm: force c17 on gcc to fix build with gcc15
Date: Sun, 04 Jan 2026 15:12:36 +0000
Message-ID: <476413.c3708169475@nixpkgs.nixlore.dev>
In-Reply-To: <476413@nixpkgs.nixlore.dev>
References: <476413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476413#issuecomment-3708169475
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened https://github.com/arakiken/mlterm/issues/157 for Darwin failures. Since the Darwin build of this package has been failing for a while now with/without GCC 15, this PR has nothing to do with it. I therefor marked it as broken for Darwin users.
