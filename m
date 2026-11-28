From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vesktop: add meta.mainDarwinApp
Date: Sat, 28 Nov 2026 07:52:19 +0000
Message-ID: <594480.patch.9bda03557742@nixpkgs.nixlore.dev>
In-Reply-To: <594480@nixpkgs.nixlore.dev>
References: <594480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594480/commits/9bda0355774272c8d1db9c3af704276c6bd00f63
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/ve/vesktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 1055eff9565a..5fd4f37c0432 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -197,6 +197,7 @@ stdenv.mkDerivation (finalAttrs: {
       pluiedev
     ];
     mainProgram = "vesktop";
+    mainDarwinApp = "Vesktop.app";
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
