From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-chrome: add meta.mainDarwinApp
Date: Sat, 28 Nov 2026 07:51:51 +0000
Message-ID: <594469.patch.0915e4d95b0a@nixpkgs.nixlore.dev>
In-Reply-To: <594469@nixpkgs.nixlore.dev>
References: <594469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594469/commits/0915e4d95b0ab0f5d9ec3adb9ff892b11342423a
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/by-name/go/google-chrome/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 5b126b87baa2..1f3e95319ad9 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -368,6 +368,7 @@ let
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "google-chrome-stable";
+    mainDarwinApp = "Google Chrome.app";
   };
 in
 if stdenvNoCC.hostPlatform.isDarwin then
