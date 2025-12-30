From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] cosmic-randr: update `updateScript`
Date: Tue, 30 Dec 2025 19:48:01 +0000
Message-ID: <475390.patch.2b66c4775299@nixpkgs.nixlore.dev>
In-Reply-To: <475390@nixpkgs.nixlore.dev>
References: <475390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475390/commits/2b66c477529971e2ba1e6608b3d7c311233aeafe
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 030a1a8ffadace8e38a8eb9a37e0368b25923c41)
---
 pkgs/by-name/co/cosmic-randr/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-randr/package.nix b/pkgs/by-name/co/cosmic-randr/package.nix
index af59745a4d4f..116681076c56 100644
--- a/pkgs/by-name/co/cosmic-randr/package.nix
+++ b/pkgs/by-name/co/cosmic-randr/package.nix
@@ -52,10 +52,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
         cosmic-autologin-noxwayland
         ;
     };
+
     updateScript = nix-update-script {
       extraArgs = [
-        "--version"
-        "unstable"
         "--version-regex"
         "epoch-(.*)"
       ];
