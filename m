From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-dephell: mark as broken on linux
Date: Mon, 04 May 2026 18:36:11 +0000
Message-ID: <516600.patch.ca38c911397c@nixpkgs.nixlore.dev>
In-Reply-To: <516600@nixpkgs.nixlore.dev>
References: <516600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516600/commits/ca38c911397c946ef8697c2efa9d3b8e0e975a92
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-dephell/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/cargo-dephell/package.nix b/pkgs/by-name/ca/cargo-dephell/package.nix
index 966c1a296326..6d7c0be31700 100644
--- a/pkgs/by-name/ca/cargo-dephell/package.nix
+++ b/pkgs/by-name/ca/cargo-dephell/package.nix
@@ -57,5 +57,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       matthiasbeyer
     ];
+    broken = stdenv.hostPlatform.isLinux;
   };
 })
