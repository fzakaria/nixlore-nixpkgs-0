From: "nix-julia" <nix-julia2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qutebrowser: remove knownVulnerabilities
Date: Sat, 14 Nov 2026 21:43:46 +0000
Message-ID: <588365.patch.c418b2d0c9dc@nixpkgs.nixlore.dev>
In-Reply-To: <588365@nixpkgs.nixlore.dev>
References: <588365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588365/commits/c418b2d0c9dc2eb7ce04ce2efcb0420e89adc7b5
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qutebrowser/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/qu/qutebrowser/package.nix b/pkgs/by-name/qu/qutebrowser/package.nix
index 4a4320a1b7c5..eef51c059173 100644
--- a/pkgs/by-name/qu/qutebrowser/package.nix
+++ b/pkgs/by-name/qu/qutebrowser/package.nix
@@ -162,9 +162,6 @@ python3.pkgs.buildPythonApplication {
     license = lib.licenses.gpl3Plus;
     mainProgram = "qutebrowser";
     platforms = if enableWideVine then [ "x86_64-linux" ] else qt6Packages.qtwebengine.meta.platforms;
-    knownVulnerabilities = [
-      "Still accepts eMudhra TLS certs."
-    ];
     maintainers = with lib.maintainers; [
       rnhmjoj
       dotlambda
