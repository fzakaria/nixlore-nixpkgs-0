From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] robo: fix composerVendor hash
Date: Wed, 31 Dec 2025 15:52:22 +0000
Message-ID: <475637.patch.0aed65f37ee3@nixpkgs.nixlore.dev>
In-Reply-To: <475637@nixpkgs.nixlore.dev>
References: <475637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475637/commits/0aed65f37ee3fbbcdba5b2375ed2482a0ba4ff4a
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256-HGVeoy6duUfRLtx05mlZc3wCOeRTzNXJXxXurZDzZFs= -> sha256-rOFY9TymSw8MatAR/yCpKaj0LupuhaIkk7QAnaKQUZ4=
---
 pkgs/by-name/ro/robo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/robo/package.nix b/pkgs/by-name/ro/robo/package.nix
index 6912fda7f6ab..1a6135c6414f 100644
--- a/pkgs/by-name/ro/robo/package.nix
+++ b/pkgs/by-name/ro/robo/package.nix
@@ -16,7 +16,7 @@ php82.buildComposerProject2 (finalAttrs: {
     hash = "sha256-OYuP56KlS9onuYcy9xL0XrH9hqf/njwVUju1pDyRgKM=";
   };
 
-  vendorHash = "sha256-HGVeoy6duUfRLtx05mlZc3wCOeRTzNXJXxXurZDzZFs=";
+  vendorHash = "sha256-rOFY9TymSw8MatAR/yCpKaj0LupuhaIkk7QAnaKQUZ4=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
