From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: add lgpl3LinkingException
Date: Tue, 08 Dec 2026 16:13:53 +0000
Message-ID: <599468.patch.d3ef96b43b82@nixpkgs.nixlore.dev>
In-Reply-To: <599468@nixpkgs.nixlore.dev>
References: <599468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599468/commits/d3ef96b43b827f030ec98c5c05905dad9778bfdc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fdaded95f4f114d76ddd0eaff4317d6b45dd0fc9)
---
 lib/licenses/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 9e72f8e290ef..49cc421985d9 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -985,6 +985,11 @@ lib.mapAttrs mkLicense (
       fullName = "GNU Lesser General Public License v2.1 or later";
     };
 
+    lgpl3LinkingException = {
+      spdxId = "LGPL-3.0-linking-exception";
+      fullName = "LGPL-3.0 Linking Exception";
+    };
+
     lgpl3Only = {
       spdxId = "LGPL-3.0-only";
       fullName = "GNU Lesser General Public License v3.0 only";
