From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] chickenPackages_5.chickenEggs.stty: unbreak on darwin
Date: Tue, 01 Dec 2026 09:22:10 +0000
Message-ID: <596030.patch.9db164b4e147@nixpkgs.nixlore.dev>
In-Reply-To: <596030@nixpkgs.nixlore.dev>
References: <596030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596030/commits/9db164b4e1476d407c1380d427ba4bc6a660e084
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/development/compilers/chicken/5/overrides.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index 52446c981bab..29d6386eadd4 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -424,6 +424,4 @@ in
   posix-mq = brokenOnDarwin;
   # Undefined symbols for architecture arm64: "_pthread_setschedprio"
   pthreads = brokenOnDarwin;
-  # error: use of undeclared identifier 'B4000000'
-  stty = brokenOnDarwin;
 }
