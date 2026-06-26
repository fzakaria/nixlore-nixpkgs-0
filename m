From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.miraie: 1.1.6 -> 1.1.7
Date: Fri, 26 Jun 2026 21:06:58 +0000
Message-ID: <535815.patch.77cfa03d02f0@nixpkgs.nixlore.dev>
In-Reply-To: <535815@nixpkgs.nixlore.dev>
References: <535815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535815/commits/77cfa03d02f0f96d914d42fde316509ed027b952
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/miraie/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/miraie/package.nix b/pkgs/servers/home-assistant/custom-components/miraie/package.nix
index 92d11cb020b0..329c83391ddb 100644
--- a/pkgs/servers/home-assistant/custom-components/miraie/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/miraie/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent rec {
   owner = "rkzofficial";
   domain = "miraie";
-  version = "1.1.6";
+  version = "1.1.7";
 
   src = fetchFromGitHub {
     owner = "rkzofficial";
     repo = "ha-miraie-ac";
     tag = "v${version}";
-    hash = "sha256-5VpLfTKOLdx8P693jaW4o79CH2NKkgkgl7ai+I6JRQs=";
+    hash = "sha256-MYSxBtNvJQmnrtFszL41OFcvv2LKPTpTkbvUKLiqpzs=";
   };
 
   dependencies = [
