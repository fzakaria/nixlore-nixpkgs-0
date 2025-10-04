From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] akkuPackages: parse more licenses
Date: Sat, 04 Oct 2025 14:58:49 +0000
Message-ID: <448555.patch.600880d077ea@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/600880d077ead3e9cfef5577b901fdb4cdd66bb6
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/akku/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/package-management/akku/default.nix b/pkgs/tools/package-management/akku/default.nix
index cc036dfa5c69..7174be0eaa98 100644
--- a/pkgs/tools/package-management/akku/default.nix
+++ b/pkgs/tools/package-management/akku/default.nix
@@ -44,29 +44,37 @@ lib.makeScope newScope (self: rec {
                 (
                   lib.licenses
                   // (with lib.licenses; {
+                    "0bsd" = bsd0;
                     "agpl" = agpl3Only;
+                    "apache-2.0" = asl20;
                     "artistic" = artistic2;
                     "bsd" = bsd3;
                     "bsd-1-clause" = bsd1;
                     "bsd-2-clause" = bsd2;
                     "bsd-3-clause" = bsd3;
+                    "cc0-1.0" = cc0;
                     "gpl" = gpl3Only;
                     "gpl-2" = gpl2Only;
+                    "gpl-2.0-or-later" = gpl2Plus;
                     "gplv2" = gpl2Only;
                     "gpl-3" = gpl3Only;
                     "gpl-3.0" = gpl3Only;
+                    "gpl-3.0-or-later" = gpl3Plus;
                     "gplv3" = gpl3Only;
                     "lgpl" = lgpl3Only;
                     "lgpl-2" = lgpl2Only;
                     "lgpl-2.0+" = lgpl2Plus;
                     "lgpl-2.1" = lgpl21Only;
                     "lgpl-2.1-or-later" = lgpl21Plus;
+                    "lgpl-3.0-or-later" = lgpl3Plus;
                     "lgpl-3" = lgpl3Only;
                     "lgplv3" = lgpl3Only;
                     "public-domain" = publicDomain;
                     "srfi" = bsd3;
                     "unicode" = ucd;
+                    "xerox" = xerox;
                     "zlib-acknowledgement" = zlib;
+                    "noassertion" = free;
                   })
                 ).${s} or s;
             in
