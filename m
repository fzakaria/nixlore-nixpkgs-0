From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add FDK-MPEG-H
Date: Tue, 17 Nov 2026 16:05:29 +0000
Message-ID: <589567.patch.0a0ec59d5877@nixpkgs.nixlore.dev>
In-Reply-To: <589567@nixpkgs.nixlore.dev>
References: <589567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589567/commits/0a0ec59d58775675e46b72000ef75257d182e865
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 1d4f27c99aa5..bfb83aa9e9b6 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -652,6 +652,11 @@ lib.mapAttrs mkLicense (
       spdxId = "FDK-AAC";
     };
 
+    fraunhofer-fdk-mpeg-h = {
+      fullName = "Fraunhofer FDK MPEG-H Software";
+      spdxId = "FDK-MPEG-H";
+    };
+
     free = {
       fullName = "Unspecified free software license";
     };
