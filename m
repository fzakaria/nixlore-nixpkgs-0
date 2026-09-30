From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] maintainers: add flyingcircus.io affiliation for osnyx
Date: Wed, 30 Sep 2026 16:57:10 +0000
Message-ID: <568731.patch.dc50ba935387@nixpkgs.nixlore.dev>
In-Reply-To: <568731@nixpkgs.nixlore.dev>
References: <568731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568731/commits/dc50ba93538724bfb2fd7b238a2d5c78e38e272f
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d038d322619a..380dd518e07c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22064,6 +22064,10 @@
     github = "osnyx";
     githubId = 104593071;
     name = "Oliver Schmidt";
+    affiliation."flyingcircus.io" = {
+      contactUnresponsive = "mailto:mail@flyingcircus.io";
+      fallbackMaintainers = [ self.leona ];
+    };
   };
   ostrolucky = {
     email = "gabriel.ostrolucky@gmail.com";
