From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] lib.licenses: add llgplPreamble
Date: Fri, 15 May 2026 11:50:40 +0000
Message-ID: <520411.patch.ee282178bfe6@nixpkgs.nixlore.dev>
In-Reply-To: <520411@nixpkgs.nixlore.dev>
References: <520411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520411/commits/ee282178bfe608193f3156b6355046eae87ca0ee
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index f7f5cc5c5c25..634d10708ff9 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1017,6 +1017,11 @@ lib.mapAttrs mkLicense (
       url = "https://opensource.franz.com/preamble.html";
     };
 
+    llgplPreamble = {
+      spdxId = "LLGPL";
+      fullName = "LLGPL Preamble";
+    };
+
     llvm-exception = {
       spdxId = "LLVM-exception";
       fullName = "LLVM Exception"; # LLVM exceptions to the Apache 2.0 License
