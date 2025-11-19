From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add additional Prism Launcher-related licenses
Date: Wed, 19 Nov 2025 18:47:43 +0000
Message-ID: <463257.patch.18ba34aae9f8@nixpkgs.nixlore.dev>
In-Reply-To: <463257@nixpkgs.nixlore.dev>
References: <463257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463257/commits/18ba34aae9f852f01be9f4de7636382a892929f0
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 5dcf1a781f4f..91abae036421 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -172,6 +172,11 @@ lib.mapAttrs mkLicense (
       fullName = "Baekmuk License";
     };
 
+    batchLicense = {
+      fullName = "Batch Icons License";
+      url = "https://github.com/rivermont/batch/blob/master/License.txt";
+    };
+
     bitstreamCharter = {
       spdxId = "Bitstream-Charter";
       fullName = "Bitstream Charter Font License";
