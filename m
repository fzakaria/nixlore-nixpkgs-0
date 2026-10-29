From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.moonraker: 1.13.4 -> 1.13.4-unstable-2026-10-23
Date: Thu, 29 Oct 2026 18:20:43 +0000
Message-ID: <580626.patch.5a8919f24630@nixpkgs.nixlore.dev>
In-Reply-To: <580626@nixpkgs.nixlore.dev>
References: <580626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580626/commits/5a8919f2463037ee5884639da4423d7a775421f3
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/marcolivierarsenault/moonraker-home-assistant/compare/1.13.4...84ff69970b03b53b69769ebdd0009b80f667c460

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../custom-components/moonraker/package.nix               | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/moonraker/package.nix b/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
index 89fa510974b9..2def5f529542 100644
--- a/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/moonraker/package.nix
@@ -14,13 +14,13 @@
 buildHomeAssistantComponent rec {
   owner = "marcolivierarsenault";
   domain = "moonraker";
-  version = "1.13.4";
+  version = "1.13.4-unstable-2026-10-23";
 
   src = fetchFromGitHub {
     owner = "marcolivierarsenault";
     repo = "moonraker-home-assistant";
-    tag = version;
-    hash = "sha256-i6ZOcCa5LD0aw6oOvVSjT6ZMfFMweS7hBBVhV4P4tv4=";
+    rev = "84ff69970b03b53b69769ebdd0009b80f667c460";
+    hash = "sha256-AMAW6ynqtCl+Bnf/4HT6RDXk72Oyr1pdI41nuxzZaAI=";
   };
 
   dependencies = [
@@ -40,7 +40,5 @@ buildHomeAssistantComponent rec {
     homepage = "https://github.com/marcolivierarsenault/moonraker-home-assistant";
     maintainers = with lib.maintainers; [ _9R ];
     license = lib.licenses.mit;
-    # https://github.com/marcolivierarsenault/moonraker-home-assistant/issues/789
-    broken = true;
   };
 }
