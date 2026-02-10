From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] wl-clipboard-rs: remove thiagokokada from maintainers
Date: Tue, 10 Feb 2026 12:13:12 +0000
Message-ID: <489059.patch.6b7079c58db6@nixpkgs.nixlore.dev>
In-Reply-To: <489059@nixpkgs.nixlore.dev>
References: <489059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489059/commits/6b7079c58db602d9ec25cbcaf9251ff91047777f
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-clipboard-rs/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/wl/wl-clipboard-rs/package.nix b/pkgs/by-name/wl/wl-clipboard-rs/package.nix
index 9ec4f6b47f29..7c602a17fec0 100644
--- a/pkgs/by-name/wl/wl-clipboard-rs/package.nix
+++ b/pkgs/by-name/wl/wl-clipboard-rs/package.nix
@@ -82,7 +82,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
     mainProgram = "wl-clip";
     maintainers = with lib.maintainers; [
-      thiagokokada
       donovanglover
     ];
   };
