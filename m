From: "9R" <git@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.hochwasserportal: 1.0.8 -> 1.0.9 release-note: https://github.com/stephan192/hochwasserportal/releases/tag/v1.0.9
Date: Fri, 24 Jul 2026 18:33:30 +0000
Message-ID: <545337.patch.a294471a87fd@nixpkgs.nixlore.dev>
In-Reply-To: <545337@nixpkgs.nixlore.dev>
References: <545337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545337/commits/a294471a87fdc06e22b376cf107a7ce001b98b89
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/hochwasserportal/package.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/hochwasserportal/package.nix b/pkgs/servers/home-assistant/custom-components/hochwasserportal/package.nix
index f5a1dc628e23..a5913a2eddef 100644
--- a/pkgs/servers/home-assistant/custom-components/hochwasserportal/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/hochwasserportal/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent rec {
   owner = "stephan192";
   domain = "hochwasserportal";
-  version = "1.0.8";
+  version = "1.0.9";
 
   src = fetchFromGitHub {
     owner = "stephan192";
     repo = "hochwasserportal";
     tag = "v${version}";
-    hash = "sha256-q2usHeWcx/1UrM7MQ156SFy8cFIiCcsmIr6721hzSLI=";
+    hash = "sha256-/mnAQc+s6L9NVzk6gDA5p1+DfY3AZ5Sy6AWhnpkT++Q=";
   };
 
   dependencies = [
