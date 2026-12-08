From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: add w3m
Date: Tue, 08 Dec 2026 15:41:47 +0000
Message-ID: <599385.patch.41f191336a3d@nixpkgs.nixlore.dev>
In-Reply-To: <599385@nixpkgs.nixlore.dev>
References: <599385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599385/commits/41f191336a3dce710fc4b53ce035e0f6ca0541fd
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index cdff2fdecdeb..aca8b75e7df6 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1741,6 +1741,11 @@ lib.mapAttrs mkLicense (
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
