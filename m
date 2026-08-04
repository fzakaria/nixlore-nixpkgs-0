From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.translatepy: modernize
Date: Tue, 04 Aug 2026 16:04:58 +0000
Message-ID: <549189.patch.0ac754de82ee@nixpkgs.nixlore.dev>
In-Reply-To: <549189@nixpkgs.nixlore.dev>
References: <549189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549189/commits/0ac754de82eeda510bcf640c97ce5006c0998137
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/translatepy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/translatepy/default.nix b/pkgs/development/python-modules/translatepy/default.nix
index f2bebbf5ff83..50f13f6d4cd9 100644
--- a/pkgs/development/python-modules/translatepy/default.nix
+++ b/pkgs/development/python-modules/translatepy/default.nix
@@ -16,6 +16,8 @@ buildPythonPackage (finalAttrs: {
   version = "2.3";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "Animenosekai";
     repo = "translate";
