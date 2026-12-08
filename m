From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_7.2.3_=E2=86=92_10.1?=
Date: Tue, 08 Dec 2026 17:52:05 +0000
Message-ID: <563157.c7525897533@nixpkgs.nixlore.dev>
In-Reply-To: <563157@nixpkgs.nixlore.dev>
References: <563157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563157#issuecomment-7525897533
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've basically got 10.0 done locally for a while now, but the llvm changes for 10.1 are kinda annoying to integrate, since upstream llvm git has some bugs (for example, the new concurrency sanitizer is missing a check for __has_builtin(__builtin_readcyclecounter) so fails to build with gcc)
