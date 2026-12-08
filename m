From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add bsd3Flex
Date: Tue, 08 Dec 2026 16:05:53 +0000
Message-ID: <599461.patch.4b6dc2e83922@nixpkgs.nixlore.dev>
In-Reply-To: <599461@nixpkgs.nixlore.dev>
References: <599461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599461/commits/4b6dc2e83922e772d126c0c6d0ff43740677f239
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f8c6ac7426fe23d0de4c9f6d3ac324026879640b)
---
 lib/licenses/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 9e72f8e290ef..c8d3e2f46da5 100644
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
