From: "9R" <git@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-component.hochwasserportal: 1.0.10 -> 1.0.11
Date: Sat, 21 Nov 2026 10:12:30 +0000
Message-ID: <591230.patch.0db22dddce67@nixpkgs.nixlore.dev>
In-Reply-To: <591230@nixpkgs.nixlore.dev>
References: <591230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591230/commits/0db22dddce675676b3dddfc3e73c755a4a5b781a
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/stephan192/hochwasserportal/releases/tag/v1.0.11
---
 .../custom-components/hochwasserportal/package.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/hochwasserportal/package.nix b/pkgs/servers/home-assistant/custom-components/hochwasserportal/package.nix
index fa5805e78c84..d039c0af59b5 100644
--- a/pkgs/servers/home-assistant/custom-components/hochwasserportal/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/hochwasserportal/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent rec {
   owner = "stephan192";
   domain = "hochwasserportal";
-  version = "1.0.10";
+  version = "1.0.11";
 
   src = fetchFromGitHub {
     owner = "stephan192";
     repo = "hochwasserportal";
     tag = "v${version}";
-    hash = "sha256-9HiFEVPkoy4FszRL0gOF/pfm8coyDvVl1muNVkThmsc=";
+    hash = "sha256-WNWNYnlTPPljccol1/rsU5YTSZtO/v16yUN6a9kE6RU=";
   };
 
   dependencies = [
