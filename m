From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] millisecond: add `pythonEnv` to `buildInputs`
Date: Tue, 18 Nov 2025 17:14:35 +0000
Message-ID: <462943.patch.f602fedbe721@nixpkgs.nixlore.dev>
In-Reply-To: <462943@nixpkgs.nixlore.dev>
References: <462943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462943/commits/f602fedbe7210090694d89334eb27c2f21131552
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is needed for both building and runtime
---
 pkgs/by-name/mi/millisecond/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mi/millisecond/package.nix b/pkgs/by-name/mi/millisecond/package.nix
index 1ea56431c645..e966978edbba 100644
--- a/pkgs/by-name/mi/millisecond/package.nix
+++ b/pkgs/by-name/mi/millisecond/package.nix
@@ -49,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libadwaita
+    pythonEnv
   ];
 
   meta = {
