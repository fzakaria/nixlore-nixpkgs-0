From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] snipes: add iedame to maintainers
Date: Sat, 05 Dec 2026 13:18:12 +0000
Message-ID: <597921.patch.018179b396b3@nixpkgs.nixlore.dev>
In-Reply-To: <597921@nixpkgs.nixlore.dev>
References: <597921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597921/commits/018179b396b39362c1d7f64e3cc10ff0154363a9
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sn/snipes/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sn/snipes/package.nix b/pkgs/by-name/sn/snipes/package.nix
index 8c3431dbb518..16e3e561009d 100644
--- a/pkgs/by-name/sn/snipes/package.nix
+++ b/pkgs/by-name/sn/snipes/package.nix
@@ -64,6 +64,7 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [
       peterhoeg
       cybershadow
+      iedame
     ];
   };
 }
