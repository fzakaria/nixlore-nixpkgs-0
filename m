From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/firefox: update policies reference documentation URL
Date: Fri, 27 Nov 2026 09:26:45 +0000
Message-ID: <594037.patch.0d1dcc4fc17c@nixpkgs.nixlore.dev>
In-Reply-To: <594037@nixpkgs.nixlore.dev>
References: <594037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594037/commits/0d1dcc4fc17c3754517ce37f73ed271c765ca1d9
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current link leads to a page that explicitly claims not to be the current reference documentation anymore. Update to the currently authoritative documentation.

Copied commit message from https://github.com/nix-community/home-manager/commit/5b76c5b8eec25fdbce4f43309b3ee10584374a26 out of laziness.
---
 nixos/modules/programs/firefox.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
index 243231e51470..3e78af791557 100644
--- a/nixos/modules/programs/firefox.nix
+++ b/nixos/modules/programs/firefox.nix
@@ -78,7 +78,7 @@ in
       description = ''
         Group policies to install.
 
-        See [Mozilla's documentation](https://mozilla.github.io/policy-templates/)
+        See [Mozilla's documentation](https://firefox-admin-docs.mozilla.org/reference/policies/)
         for a list of available options.
 
         This can be used to install extensions declaratively! Check out the
