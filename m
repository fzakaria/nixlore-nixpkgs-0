From: "9R" <git@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.hochwasserportal: 1.0.9 -> 1.0.10 release note: https://github.com/stephan192/hochwasserportal/releases/tag/v1.0.10
Date: Sun, 15 Nov 2026 19:40:12 +0000
Message-ID: <588716.patch.358ee1fafa2b@nixpkgs.nixlore.dev>
In-Reply-To: <588716@nixpkgs.nixlore.dev>
References: <588716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588716/commits/358ee1fafa2b23fa6c154a476df95c397c4cc24a
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/hochwasserportal/package.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/hochwasserportal/package.nix b/pkgs/servers/home-assistant/custom-components/hochwasserportal/package.nix
index a5913a2eddef..fa5805e78c84 100644
--- a/pkgs/servers/home-assistant/custom-components/hochwasserportal/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/hochwasserportal/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent rec {
   owner = "stephan192";
   domain = "hochwasserportal";
-  version = "1.0.9";
+  version = "1.0.10";
 
   src = fetchFromGitHub {
     owner = "stephan192";
     repo = "hochwasserportal";
     tag = "v${version}";
-    hash = "sha256-/mnAQc+s6L9NVzk6gDA5p1+DfY3AZ5Sy6AWhnpkT++Q=";
+    hash = "sha256-9HiFEVPkoy4FszRL0gOF/pfm8coyDvVl1muNVkThmsc=";
   };
 
   dependencies = [
