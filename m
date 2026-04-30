From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] firefox-devedition-unwrapped: update changelog
Date: Thu, 30 Apr 2026 01:49:24 +0000
Message-ID: <514921.patch.bea31b80e800@nixpkgs.nixlore.dev>
In-Reply-To: <514921@nixpkgs.nixlore.dev>
References: <514921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514921/commits/bea31b80e800b34cb53ef0f52535ec984dda21c5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/packages/firefox-devedition.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
index 235be9bf0062..6377567fe3a7 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-devedition.nix
@@ -29,7 +29,7 @@ buildMozillaMach rec {
   '';
 
   meta = {
-    changelog = "https://www.mozilla.org/en-US/firefox/${lib.versions.majorMinor version}beta/releasenotes/";
+    changelog = "https://www.firefox.com/en-US/firefox/150.0beta/releasenotes/?redirect_source=mozilla-org";
     description = "Web browser built from Firefox Developer Edition source tree";
     homepage = "http://www.mozilla.com/en-US/firefox/";
     maintainers = with lib.maintainers; [
