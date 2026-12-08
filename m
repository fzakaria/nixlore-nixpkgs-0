From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add bsd3Flex
Date: Tue, 08 Dec 2026 15:19:16 +0000
Message-ID: <599380.patch.f8c6ac7426fe@nixpkgs.nixlore.dev>
In-Reply-To: <599380@nixpkgs.nixlore.dev>
References: <599380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599380/commits/f8c6ac7426fe23d0de4c9f6d3ac324026879640b
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index cdff2fdecdeb..e5cf22d92570 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -235,6 +235,11 @@ lib.mapAttrs mkLicense (
       fullName = "BSD 3-Clause Clear License";
     };
 
+    bsd3Flex = {
+      spdxId = "BSD-3-Clause-flex";
+      fullName = "BSD 3-Clause Flex variant";
+    };
+
     bsd3Lbnl = {
       spdxId = "BSD-3-Clause-LBNL";
       fullName = "Lawrence Berkeley National Labs BSD variant license";
