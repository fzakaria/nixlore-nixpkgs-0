From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.tibber_local: 2026.11.1 -> 2026.11.3
Date: Sun, 29 Nov 2026 18:56:37 +0000
Message-ID: <595174.patch.48f29b4f3f3c@nixpkgs.nixlore.dev>
In-Reply-To: <595174@nixpkgs.nixlore.dev>
References: <595174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595174/commits/48f29b4f3f3ceb419749f562d52def1ec040ac90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/tibber_local/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix b/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
index be46c2d88ce7..804dad678415 100644
--- a/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "marq24";
   domain = "tibber_local";
-  version = "2026.11.1";
+  version = "2026.11.3";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha-tibber-pulse-local";
     tag = version;
-    hash = "sha256-j9LZJn0aLve+wTUEro8KbmxsGL8d2xXP2dF1GQQT1CA=";
+    hash = "sha256-D4sSpzZSAnBhNmf7ZjQ0MjgBQ28Y3+c0Gwm2piym40M=";
   };
 
   dependencies = [
