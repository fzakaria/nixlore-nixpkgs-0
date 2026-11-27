From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: add segv
Date: Fri, 27 Nov 2026 19:32:15 +0000
Message-ID: <594315.patch.740db848553d@nixpkgs.nixlore.dev>
In-Reply-To: <594315@nixpkgs.nixlore.dev>
References: <594315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594315/commits/740db848553df2e045202868aebb4617688e18e8
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index cdff2fdecdeb..076edb126ce2 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1461,6 +1461,12 @@ lib.mapAttrs mkLicense (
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
