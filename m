From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thin-provisioning-tools: enable structuredAttrs
Date: Sat, 17 Oct 2026 01:46:24 +0000
Message-ID: <575075.patch.2f61f168a02c@nixpkgs.nixlore.dev>
In-Reply-To: <575075@nixpkgs.nixlore.dev>
References: <575075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575075/commits/2f61f168a02c5db1e8e17c683a42cbea62fd0997
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thin-provisioning-tools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/th/thin-provisioning-tools/package.nix b/pkgs/by-name/th/thin-provisioning-tools/package.nix
index b29e635357c4..d1195cf7cad3 100644
--- a/pkgs/by-name/th/thin-provisioning-tools/package.nix
+++ b/pkgs/by-name/th/thin-provisioning-tools/package.nix
@@ -11,6 +11,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "thin-provisioning-tools";
   version = "1.3.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "jthornber";
     repo = "thin-provisioning-tools";
