From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: add mpich2
Date: Tue, 05 May 2026 12:56:41 +0000
Message-ID: <516853.patch.2b7f24eeb87e@nixpkgs.nixlore.dev>
In-Reply-To: <516853@nixpkgs.nixlore.dev>
References: <516853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516853/commits/2b7f24eeb87e8ed1df82d13f1b74347bd7f9d970
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 12301021e9c8..af74fc7fdb41 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1067,6 +1067,11 @@ lib.mapAttrs mkLicense (
       fullName = "MIT Open Group variant";
     };
 
+    mpich2 = {
+      spdxId = "mpich2";
+      fullName = "mpich2 License";
+    };
+
     mpl10 = {
       spdxId = "MPL-1.0";
       fullName = "Mozilla Public License 1.0";
