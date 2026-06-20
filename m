From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wsgiprox: modernize
Date: Sat, 20 Jun 2026 16:19:04 +0000
Message-ID: <533651.patch.d9b46edd1814@nixpkgs.nixlore.dev>
In-Reply-To: <533651@nixpkgs.nixlore.dev>
References: <533651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533651/commits/d9b46edd1814df7ea9cb07bdd0bf0b858b56bd2a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wsgiprox/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/wsgiprox/default.nix b/pkgs/development/python-modules/wsgiprox/default.nix
index d7cdde6fb600..f19e06dd3833 100644
--- a/pkgs/development/python-modules/wsgiprox/default.nix
+++ b/pkgs/development/python-modules/wsgiprox/default.nix
@@ -12,6 +12,8 @@ buildPythonPackage {
   version = "1.5.2";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "webrecorder";
     repo = "wsgiprox";
