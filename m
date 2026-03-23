From: =?utf-8?q?Michal_Koutensk=C3=BD?= <michal@koutensky.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aonsoku: add autrimpo to maintainers
Date: Mon, 23 Mar 2026 16:36:10 +0000
Message-ID: <502708.patch.f3c0c0c860a4@nixpkgs.nixlore.dev>
In-Reply-To: <502708@nixpkgs.nixlore.dev>
References: <502708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502708/commits/f3c0c0c860a41b7a3a2c0e12e8a93aaaaffa8cbc
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ao/aonsoku/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ao/aonsoku/package.nix b/pkgs/by-name/ao/aonsoku/package.nix
index fcaaf28a4ad6..43f0be90bcd2 100644
--- a/pkgs/by-name/ao/aonsoku/package.nix
+++ b/pkgs/by-name/ao/aonsoku/package.nix
@@ -105,6 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/victoralvesf/aonsoku/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      autrimpo
       genga898
     ];
     mainProgram = "Aonsoku";
