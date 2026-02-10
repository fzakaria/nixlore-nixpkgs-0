From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] cargo-nextest: add figsoda to maintainers
Date: Tue, 10 Feb 2026 21:37:27 +0000
Message-ID: <489217.patch.b2272c8006fb@nixpkgs.nixlore.dev>
In-Reply-To: <489217@nixpkgs.nixlore.dev>
References: <489217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489217/commits/b2272c8006fbc8a4f21ca5e89d43f8cd42f54997
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-nextest/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/cargo-nextest/package.nix b/pkgs/by-name/ca/cargo-nextest/package.nix
index 76d4a07346d7..a1fc26948707 100644
--- a/pkgs/by-name/ca/cargo-nextest/package.nix
+++ b/pkgs/by-name/ca/cargo-nextest/package.nix
@@ -49,6 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       matthiasbeyer
       chrjabs
+      figsoda
     ];
   };
 })
