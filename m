From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: add segv
Date: Fri, 31 Jul 2026 19:38:29 +0000
Message-ID: <547878.patch.94d411d0ee44@nixpkgs.nixlore.dev>
In-Reply-To: <547878@nixpkgs.nixlore.dev>
References: <547878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547878/commits/94d411d0ee44adcd7f5dcac9d8c32d10f8e152c7
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 7e2f779cc49b..acaf58092f4a 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1371,6 +1371,12 @@ lib.mapAttrs mkLicense (
       fullName = "Ruby License";
     };
 
+    segv = {
+      fullName = "SEGV License";
+      free = false;
+      url = "https://xn--gckvb8fzb.com/segv/";
+    };
+
     sendmail = {
       spdxId = "Sendmail";
       fullName = "Sendmail License";
