From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.solis_modbus: 4.2.6 -> 4.3.0
Date: Fri, 02 Oct 2026 04:37:45 +0000
Message-ID: <569289.patch.a0b70a177fe8@nixpkgs.nixlore.dev>
In-Reply-To: <569289@nixpkgs.nixlore.dev>
References: <569289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569289/commits/a0b70a177fe8422299276f3eb10c09988fdbcbb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/solis_modbus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/solis_modbus/package.nix b/pkgs/servers/home-assistant/custom-components/solis_modbus/package.nix
index 7f188d79a90c..a8f567747d9d 100644
--- a/pkgs/servers/home-assistant/custom-components/solis_modbus/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/solis_modbus/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "Pho3niX90";
   domain = "solis_modbus";
-  version = "4.2.6";
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "Pho3niX90";
     repo = "solis_modbus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M8ECmFdujnlSVVWckdTEwDAWFFl9yzbTIqK9hMxClpk=";
+    hash = "sha256-mJ9v0QwP8SOfZwQW6eXoyOQfg3+Bq9B+th5FE0+Kfco=";
   };
 
   dependencies = [
