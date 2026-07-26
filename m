From: "myul" <52401682+mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: fix myul GitHub account and add email
Date: Sun, 26 Jul 2026 07:02:57 +0000
Message-ID: <545863.patch.641840f22d50@nixpkgs.nixlore.dev>
In-Reply-To: <545863@nixpkgs.nixlore.dev>
References: <545863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545863/commits/641840f22d500ae78146a2f0cbff4f1f53ca3950
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original PR #520307 accidentally used the wrong GitHub account.
Fix github from myul to mtul0729 and add email hdx0729@gmail.com.
---
 maintainers/maintainer-list.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 109391639f53..bf0e9a264ac9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19492,8 +19492,9 @@
     keys = [ { fingerprint = "086E EF20 D54E D348 E5BA  6263 16E9 43E6 596F FB4E"; } ];
   };
   myul = {
-    github = "myul";
-    githubId = 27887735;
+    email = "hdx0729@gmail.com";
+    github = "mtul0729";
+    githubId = 52401682;
     name = "myul";
   };
   myypo = {
