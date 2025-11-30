From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] euphonica: add aaravrav to maintainers
Date: Sun, 30 Nov 2025 10:25:38 +0000
Message-ID: <466520.patch.39db5febd310@nixpkgs.nixlore.dev>
In-Reply-To: <466520@nixpkgs.nixlore.dev>
References: <466520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466520/commits/39db5febd31051c61cbc030fc5be98a939052b3f
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eu/euphonica/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/eu/euphonica/package.nix b/pkgs/by-name/eu/euphonica/package.nix
index 64fbff9d3442..679c78f5a611 100644
--- a/pkgs/by-name/eu/euphonica/package.nix
+++ b/pkgs/by-name/eu/euphonica/package.nix
@@ -82,7 +82,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "MPD client with delusions of grandeur, made with Rust, GTK and Libadwaita";
     homepage = "https://github.com/htkhiem/euphonica";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ paperdigits ];
+    maintainers = with lib.maintainers; [
+      paperdigits
+      aaravrav
+    ];
     mainProgram = "euphonica";
     platforms = with lib.platforms; linux;
   };
