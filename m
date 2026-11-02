From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.lomiri.desktop-appinteractions: Adjust to changed default sharing page in lomiri-gallery-app
Date: Mon, 02 Nov 2026 20:28:16 +0000
Message-ID: <582396.patch.32c9d4ea8726@nixpkgs.nixlore.dev>
In-Reply-To: <582396@nixpkgs.nixlore.dev>
References: <582396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582396/commits/32c9d4ea87263f8dc0badf1eab5cf424ff6f0671
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lomiri.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/lomiri.nix b/nixos/tests/lomiri.nix
index 592cfea4c627..b02008fc61e0 100644
--- a/nixos/tests/lomiri.nix
+++ b/nixos/tests/lomiri.nix
@@ -665,7 +665,7 @@ in
               mouse_click(540, 80)
 
               # Expect Gallery to be brought into the foreground, with its sharing page open
-              wait_for_text("Photos")
+              wait_for_text("Events")
 
               # If lomiri-content-hub encounters a problem, it may have crashed the original application issuing the request.
               # Check that it's still alive
