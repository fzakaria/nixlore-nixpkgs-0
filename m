From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: add w3m
Date: Tue, 08 Dec 2026 16:08:35 +0000
Message-ID: <599464.patch.7756649b027e@nixpkgs.nixlore.dev>
In-Reply-To: <599464@nixpkgs.nixlore.dev>
References: <599464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599464/commits/7756649b027ee5031c21961d92e790893c285650
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 41f191336a3dce710fc4b53ce035e0f6ca0541fd)
---
 lib/licenses/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 9e72f8e290ef..91045f93e6d0 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1736,6 +1736,11 @@ lib.mapAttrs mkLicense (
       fullName = "W3C Software Notice and Document License (2015-05-13)";
     };
 
+    w3m = {
+      spdxId = "w3m";
+      fullName = "w3m License";
+    };
+
     wadalab = {
       fullName = "Wadalab Font License";
       url = "https://fedoraproject.org/wiki/Licensing:Wadalab?rd=Licensing/Wadalab";
