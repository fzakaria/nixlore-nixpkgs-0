From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ruby_3_3: 3.3.12 -> 3.3.13
Date: Fri, 23 Oct 2026 17:58:34 +0000
Message-ID: <577967.patch.98eb2c6b1b08@nixpkgs.nixlore.dev>
In-Reply-To: <577967@nixpkgs.nixlore.dev>
References: <577967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577967/commits/98eb2c6b1b08c8f21d71e4e1cda3d8f64ddfe08a
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security  patch release.
Announcement: https://www.ruby-lang.org/en/news/2026/10/23/regexp-fixes-for-gitlab-cves/
Release notes: https://github.com/ruby/ruby/releases/tag/v3_3_13

Fixes: CVE-2026-89078, CVE-2026-93577, CVE-2026-97229, CVE-2026-110264
---
 pkgs/development/interpreters/ruby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 642139c20212..2fc93127e4f4 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -399,8 +399,8 @@ in
   mkRuby = generic;
 
   ruby_3_3 = generic {
-    version = rubyVersion "3" "3" "12" "";
-    hash = "sha256-sG1jvq4nGTMDPifwo4m8WCoAnnhFNX1ENlw53lJaBRs=";
+    version = rubyVersion "3" "3" "13" "";
+    hash = "sha256-TK5y6XG9HNsgyofSmRERgkF8UnbBYt6OrQqwUxQmzWE=";
     cargoHash = "sha256-xE7Cv+NVmOHOlXa/Mg72CTSaZRb72lOja98JBvxPvSs=";
   };
 
