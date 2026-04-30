From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] firefox-beta-unwrapped: update changelog
Date: Thu, 30 Apr 2026 01:49:23 +0000
Message-ID: <514921.patch.d3250baefc93@nixpkgs.nixlore.dev>
In-Reply-To: <514921@nixpkgs.nixlore.dev>
References: <514921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514921/commits/d3250baefc933de4585db195bea5d695a5fc5b0e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/firefox/packages/firefox-beta.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-beta.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-beta.nix
index 6864ad465b89..dc115b9a6a95 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-beta.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-beta.nix
@@ -18,7 +18,7 @@ buildMozillaMach rec {
   };
 
   meta = {
-    changelog = "https://www.mozilla.org/en-US/firefox/${lib.versions.majorMinor version}beta/releasenotes/";
+    changelog = "https://www.firefox.com/en-US/firefox/150.0beta/releasenotes/?redirect_source=mozilla-org";
     description = "Web browser built from Firefox Beta Release source tree";
     homepage = "http://www.mozilla.com/en-US/firefox/";
     maintainers = with lib.maintainers; [ jopejoe1 ];
