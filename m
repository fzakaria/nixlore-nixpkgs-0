From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: add w3m
Date: Tue, 08 Dec 2026 16:12:10 +0000
Message-ID: <599465.patch.a680f2b75f4c@nixpkgs.nixlore.dev>
In-Reply-To: <599465@nixpkgs.nixlore.dev>
References: <599465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599465/commits/a680f2b75f4c45d81044c7ea58f62b91939b93f8
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 41f191336a3dce710fc4b53ce035e0f6ca0541fd)
---
 lib/licenses/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 8543f1c32907..fc9bd68cb51d 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1572,6 +1572,11 @@ lib.mapAttrs mkLicense (
       fullName = "W3C Software Notice and License (1998-07-20)";
     };
 
+    w3m = {
+      spdxId = "w3m";
+      fullName = "w3m License";
+    };
+
     wadalab = {
       fullName = "Wadalab Font License";
       url = "https://fedoraproject.org/wiki/Licensing:Wadalab?rd=Licensing/Wadalab";
