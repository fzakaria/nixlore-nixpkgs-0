From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.meshcore: 3.0.1 -> 3.0.2
Date: Thu, 15 Oct 2026 11:45:51 +0000
Message-ID: <574423.patch.46423b19f466@nixpkgs.nixlore.dev>
In-Reply-To: <574423@nixpkgs.nixlore.dev>
References: <574423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574423/commits/46423b19f46621575572414827a7877d8a777f39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/meshcore/package.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/meshcore/package.nix b/pkgs/servers/home-assistant/custom-components/meshcore/package.nix
index 5611fc752c20..7f20a40e7c60 100644
--- a/pkgs/servers/home-assistant/custom-components/meshcore/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/meshcore/package.nix
@@ -15,13 +15,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "meshcore-dev";
   domain = "meshcore";
-  version = "3.0.1";
+  version = "3.0.2";
 
   src = fetchFromGitHub {
     owner = "meshcore-dev";
     repo = "meshcore-ha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-psPwZcMypAXf5vMvJZcSwPRxxbHkqEW3BwbTrw7u2qc=";
+    hash = "sha256-eshYgWo37lxTJJiRKMMlIYZsKtjXr7GjKhywH4ABPao=";
   };
 
   dependencies = [
