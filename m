From: "tk" <49250442+tkr-sh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add tk
Date: Wed, 21 Oct 2026 20:51:00 +0000
Message-ID: <577008.patch.9d256ac698a2@nixpkgs.nixlore.dev>
In-Reply-To: <577008@nixpkgs.nixlore.dev>
References: <577008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577008/commits/9d256ac698a20e5db56b9d2bc408268b134f28eb
X-GitHub-Login: tkr-sh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   | 5 +++++
 pkgs/by-name/tk/tkbar/package.nix | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b53c3f251ec..98974fd87acc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29871,6 +29871,11 @@
     githubId = 36288711;
     name = "Tim Keller";
   };
+  tk = {
+    github = "tkr-sh";
+    githubId = 49250442;
+    name = "tk";
+  };
   tkerber = {
     email = "tk@drwx.org";
     github = "tkerber";
diff --git a/pkgs/by-name/tk/tkbar/package.nix b/pkgs/by-name/tk/tkbar/package.nix
index f3ba48ac581f..79ba9d442e49 100644
--- a/pkgs/by-name/tk/tkbar/package.nix
+++ b/pkgs/by-name/tk/tkbar/package.nix
@@ -114,6 +114,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     mainProgram = "tkbar";
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ tk ];
   };
 })
