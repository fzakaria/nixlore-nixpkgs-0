From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] signal-desktop: 7.66.0 -> 7.70.0
Date: Sat, 06 Sep 2025 09:54:25 +0000
Message-ID: <440205.c3261724800@nixpkgs.nixlore.dev>
In-Reply-To: <440205@nixpkgs.nixlore.dev>
References: <440205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440205#issuecomment-3261724800
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failure on `x86_64-linux` is due to it trying to build electron and timing out, `aarch64-linux` is the [usual thing](https://github.com/NixOS/nixpkgs/pull/426448#issuecomment-3124456540). I've verified manually that the tests pass.
