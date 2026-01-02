From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs/river-classic: ship default init executable
Date: Fri, 02 Jan 2026 10:50:31 +0000
Message-ID: <476205.patch.a13809ad913b@nixpkgs.nixlore.dev>
In-Reply-To: <476205@nixpkgs.nixlore.dev>
References: <476205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476205/commits/a13809ad913bd30b498f1aa6cc6d16431483fb0b
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-classic/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ri/river-classic/package.nix b/pkgs/by-name/ri/river-classic/package.nix
index 42d82834a8ec..36672107c75f 100644
--- a/pkgs/by-name/ri/river-classic/package.nix
+++ b/pkgs/by-name/ri/river-classic/package.nix
@@ -71,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     install contrib/river.desktop -Dt $out/share/wayland-sessions
+    install -Dm755 example/init -t $out/example/
   '';
 
   doInstallCheck = true;
