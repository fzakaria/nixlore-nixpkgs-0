From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] buildHomeAssistantComponent: fix typo in check_manifest.py
Date: Tue, 02 Dec 2025 16:59:51 +0000
Message-ID: <467204.patch.fa5cf3e5ea64@nixpkgs.nixlore.dev>
In-Reply-To: <467204@nixpkgs.nixlore.dev>
References: <467204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467204/commits/fa5cf3e5ea64e96c75235fb18627d7d2f5ba917a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/build-custom-component/check_manifest.py     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/build-custom-component/check_manifest.py b/pkgs/servers/home-assistant/build-custom-component/check_manifest.py
index c2a41584effc..7091f49800af 100644
--- a/pkgs/servers/home-assistant/build-custom-component/check_manifest.py
+++ b/pkgs/servers/home-assistant/build-custom-component/check_manifest.py
@@ -68,7 +68,7 @@ def main(args):
     # At least one manifest should match the component name
     ok &= any(check_derivation_name(manifest) for manifest in manifests)
 
-    # All requirements need to match, use `ignoreRequirementVersion` to ignore too strict version constraints
+    # All requirements need to match, use `ignoreVersionRequirement` to ignore too strict version constraints
     ok &= all(
         check_requirements(manifest, args.ignore_version_requirement)
         for manifest in manifests
