From: "Mehmet Samet Duman" <yongdohyun@projecttick.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] licenses: add additional MeshMC-related licenses
Date: Mon, 13 Apr 2026 16:29:49 +0000
Message-ID: <509620.patch.69ff3a2dee31@nixpkgs.nixlore.dev>
In-Reply-To: <509620@nixpkgs.nixlore.dev>
References: <509620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509620/commits/69ff3a2dee3192562404008bc306cc66681a516e
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 416891232e84..a214b222a95c 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -177,6 +177,11 @@ lib.mapAttrs mkLicense (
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
