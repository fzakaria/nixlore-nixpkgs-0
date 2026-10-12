From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: add nvidiaCuptiPython
Date: Mon, 12 Oct 2026 21:30:44 +0000
Message-ID: <573385.patch.efadb278fe34@nixpkgs.nixlore.dev>
In-Reply-To: <573385@nixpkgs.nixlore.dev>
References: <573385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573385/commits/efadb278fe34a8dc332c1d99d30a134e05041a6f
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 1b54bff4c484..3b975e849ddc 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -1243,6 +1243,14 @@ lib.mapAttrs mkLicense (
       redistributable = true;
     };
 
+    nvidiaCuptiPython = {
+      shortName = "CUPTI Python License";
+      fullName = "NVIDIA Software License Agreement for CUPTI Python";
+      url = "https://docs.nvidia.com/cupti-python/nvidia-cupti-python-license.html";
+      free = false;
+      redistributable = false;
+    };
+
     nvidiaCudnn = {
       shortName = "cuDNN EULA";
       fullName = "cuDNN SUPPLEMENT TO SOFTWARE LICENSE AGREEMENT FOR NVIDIA SOFTWARE DEVELOPMENT KITS";
