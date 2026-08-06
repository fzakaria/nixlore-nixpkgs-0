From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.typing-inspect: modernize
Date: Thu, 06 Aug 2026 14:47:37 +0000
Message-ID: <549897.patch.63a64b7c6b6c@nixpkgs.nixlore.dev>
In-Reply-To: <549897@nixpkgs.nixlore.dev>
References: <549897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549897/commits/63a64b7c6b6cdc72c557ab2ff2d24a3b4ebb69ae
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typing-inspect/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/typing-inspect/default.nix b/pkgs/development/python-modules/typing-inspect/default.nix
index bda0308c6b35..65d7d75c1e41 100644
--- a/pkgs/development/python-modules/typing-inspect/default.nix
+++ b/pkgs/development/python-modules/typing-inspect/default.nix
@@ -13,6 +13,8 @@ buildPythonPackage {
   version = "0.9.0-unstable-2025-10-20";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "ilevkivskyi";
     repo = "typing_inspect";
