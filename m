From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib.licenses: add DSAL
Date: Sun, 29 Nov 2026 18:16:04 +0000
Message-ID: <595159.patch.413b840826e2@nixpkgs.nixlore.dev>
In-Reply-To: <595159@nixpkgs.nixlore.dev>
References: <595159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595159/commits/413b840826e2926e00f45b487dd1be10d0431cc8
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index cdff2fdecdeb..f903fd93363a 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -540,6 +540,13 @@ lib.mapAttrs mkLicense (
       fullName = "Detection Rule License 1.0";
     };
 
+    dsal = {
+      fullName = "Dragonfly Source-Available License";
+      url = "https://github.com/dragonflydb/dragonfly/blob/v2.1/LICENSE.md";
+      free = false;
+      redistributable = false;
+    };
+
     dtoa = {
       spdxId = "dtoa";
       fullName = "dtoa License";
