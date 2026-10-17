From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/49] home-assistant: remove redundant structuredAttrs from internal Python module
Date: Sat, 17 Oct 2026 12:31:18 +0000
Message-ID: <575230.patch.81ff1f1a4469@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/81ff1f1a446914b20f7933a9fc27ca005bc32d2c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/python-modules/gazetteer-matcher/default.nix  | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/python-modules/gazetteer-matcher/default.nix b/pkgs/servers/home-assistant/python-modules/gazetteer-matcher/default.nix
index 73590f29f7c2..81299f2888e3 100644
--- a/pkgs/servers/home-assistant/python-modules/gazetteer-matcher/default.nix
+++ b/pkgs/servers/home-assistant/python-modules/gazetteer-matcher/default.nix
@@ -13,7 +13,6 @@ buildPythonPackage (finalAttrs: {
   pname = "gazetteer-matcher";
   version = "1.1.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "OHF-Voice";
