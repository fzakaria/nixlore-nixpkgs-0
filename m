From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] home-assistant-custom-components.ecoflow_ble: 1.0.2 -> 1.0.3
Date: Wed, 05 Aug 2026 17:38:22 +0000
Message-ID: <549606.patch.39a89569df03@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/39a89569df036942b4c619c79c1eb07415c5d940
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rabits/ha-ef-ble/compare/v1.0.2...v1.0.3

Changelog: https://github.com/rabits/ha-ef-ble/releases/tag/v1.0.3
---
 .../home-assistant/custom-components/ecoflow_ble/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix b/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix
index 47115b02edb4..676ef6523789 100644
--- a/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix
@@ -18,13 +18,13 @@
 buildHomeAssistantComponent rec {
   owner = "rabits";
   domain = "ef_ble";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "rabits";
     repo = "ha-ef-ble";
     tag = "v${version}";
-    hash = "sha256-ZLJi+gQRAZFDqZT86ntxA2/mNiuLPRi4hr5mESxLSz0=";
+    hash = "sha256-ufuAqz2aJaW/solzL7aoDyJQYZyp84Jjw9d0gZvDZn0=";
   };
 
   dependencies = [
