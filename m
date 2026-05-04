From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{64, Wow}Packages.*: add aarch64 support
Date: Mon, 04 May 2026 14:52:01 +0000
Message-ID: <515625.r4221077020@nixpkgs.nixlore.dev>
In-Reply-To: <515625@nixpkgs.nixlore.dev>
References: <515625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515625#pullrequestreview-4221077020
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally looks good, although I couldn't test -- I have no aarch64 builder available nor any aarch64 windows app to test.

Also regarding llvm-mingw -- using prebuilts generally acceptable, but I didn't like it much. Could we (probably later) switch to source build?
