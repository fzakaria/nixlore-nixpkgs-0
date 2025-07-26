From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opengist: add newam to maintainers
Date: Sat, 26 Jul 2025 19:46:47 +0000
Message-ID: <428674.patch.cb83f794c3be@nixpkgs.nixlore.dev>
In-Reply-To: <428674@nixpkgs.nixlore.dev>
References: <428674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428674/commits/cb83f794c3be79ddbfb782887c326d5f6d96b268
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opengist/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opengist/package.nix b/pkgs/by-name/op/opengist/package.nix
index 4e25e98dffdd..8d1a973d20cf 100644
--- a/pkgs/by-name/op/opengist/package.nix
+++ b/pkgs/by-name/op/opengist/package.nix
@@ -85,7 +85,10 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.agpl3Only;
     changelog = "https://github.com/thomiceli/opengist/blob/v${finalAttrs.version}/CHANGELOG.md";
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ phanirithvij ];
+    maintainers = with lib.maintainers; [
+      phanirithvij
+      newam
+    ];
     mainProgram = "opengist";
   };
 })
