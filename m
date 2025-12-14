From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_gopher64_1.0.17_=E2=86=92_1.1.11?=
Date: Sun, 14 Dec 2025 13:17:02 +0000
Message-ID: <470283.c3650991119@nixpkgs.nixlore.dev>
In-Reply-To: <470283@nixpkgs.nixlore.dev>
References: <470283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470283#issuecomment-3650991119
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for opening the issue.
I'm aware the package version is very outdated. However, I have not been able to do anything about it, because upstream has dropped official support for non-clang-based builds, and unfortunately, nixpkgs doesn't really allow us to properly override the default C/C++ compiler used by rustc+cargo (gcc) with clang.
I have made multiple attempts to hack around it, but I just can't figure it out. :/
