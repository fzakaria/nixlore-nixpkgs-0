From: "Louca Guermeur" <louca.guermeur@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] budslink: add __structuredAttrs = true and strictDeps = true
Date: Sat, 23 May 2026 11:25:38 +0000
Message-ID: <523317.patch.89a85a16f5ab@nixpkgs.nixlore.dev>
In-Reply-To: <523317@nixpkgs.nixlore.dev>
References: <523317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523317/commits/89a85a16f5abca295b9ede3bf861b8365346fc11
X-GitHub-Login: Loukakou13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/budslink/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bu/budslink/package.nix b/pkgs/by-name/bu/budslink/package.nix
index f5afd29c75fa..d177964ab473 100644
--- a/pkgs/by-name/bu/budslink/package.nix
+++ b/pkgs/by-name/bu/budslink/package.nix
@@ -31,6 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-s87pFrSY8esCYsqZ4M3mPRxoo29qrgFbEYBdk9E/P/A=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     meson
     ninja
