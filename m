From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rocmPackages.hiprt: add rocm team
Date: Wed, 17 Sep 2025 00:20:25 +0000
Message-ID: <443608.patch.d51e74bd5107@nixpkgs.nixlore.dev>
In-Reply-To: <443608@nixpkgs.nixlore.dev>
References: <443608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443608/commits/d51e74bd5107155b99354a23c7fc9b346cf92fd2
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/hiprt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/rocm-modules/6/hiprt/default.nix b/pkgs/development/rocm-modules/6/hiprt/default.nix
index bca1da365c71..e9bff45a7d72 100644
--- a/pkgs/development/rocm-modules/6/hiprt/default.nix
+++ b/pkgs/development/rocm-modules/6/hiprt/default.nix
@@ -58,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       mksafavi
     ];
+    teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
   };
 })
