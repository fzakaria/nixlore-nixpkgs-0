From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clairvoyance: 2.5.3 -> 2.5.4
Date: Mon, 18 Aug 2025 18:16:41 +0000
Message-ID: <434784.patch.6109efe52eab@nixpkgs.nixlore.dev>
In-Reply-To: <434784@nixpkgs.nixlore.dev>
References: <434784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434784/commits/6109efe52eab33d946eb8c841a57739913e02be2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clairvoyance/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clairvoyance/package.nix b/pkgs/by-name/cl/clairvoyance/package.nix
index 986f22edecf2..668df09dec20 100644
--- a/pkgs/by-name/cl/clairvoyance/package.nix
+++ b/pkgs/by-name/cl/clairvoyance/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "clairvoyance";
-  version = "2.5.3";
+  version = "2.5.4";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "nikitastupin";
     repo = "clairvoyance";
     tag = "v${version}";
-    hash = "sha256-CVXa2HvX7M0cwqnTeZVETg07j324ATQuMNreEgAC2QA=";
+    hash = "sha256-5PbvR0HVvA2xFzD+Jtisxuk68pdM29NyweFbZKBbhzs=";
   };
 
   pythonRelaxDeps = [ "rich" ];
@@ -50,7 +50,7 @@ python3.pkgs.buildPythonApplication rec {
     description = "Tool to obtain GraphQL API schemas";
     mainProgram = "clairvoyance";
     homepage = "https://github.com/nikitastupin/clairvoyance";
-    changelog = "https://github.com/nikitastupin/clairvoyance/releases/tag/v${version}";
+    changelog = "https://github.com/nikitastupin/clairvoyance/releases/tag/${src.tag}";
     license = with lib.licenses; [ asl20 ];
     maintainers = with lib.maintainers; [ fab ];
   };
