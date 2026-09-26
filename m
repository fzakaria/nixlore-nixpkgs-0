From: "Katsumi Takeuchi" <contact@recutita.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-oneapi-toolkit: add recutita as maintainer
Date: Sat, 26 Sep 2026 05:00:46 +0000
Message-ID: <567059.patch.f9e4b130e6ee@nixpkgs.nixlore.dev>
In-Reply-To: <567059@nixpkgs.nixlore.dev>
References: <567059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567059/commits/f9e4b130e6ee2925f62013d2d6b9306637cc14bd
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-oneapi-toolkit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
index 1d75f25e20fa..ad57f90a5876 100644
--- a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
+++ b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
@@ -329,6 +329,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       balsoft
       kilyanni
+      recutita
     ];
     platforms = [ "x86_64-linux" ];
   };
