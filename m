From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zvbi: enable strictDeps
Date: Sat, 24 Oct 2026 09:28:16 +0000
Message-ID: <578228.patch.eb046a76af50@nixpkgs.nixlore.dev>
In-Reply-To: <578228@nixpkgs.nixlore.dev>
References: <578228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578228/commits/eb046a76af500a702dca33f6f0d1a17079ddfd76
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zv/zvbi/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/zv/zvbi/package.nix b/pkgs/by-name/zv/zvbi/package.nix
index ea33b1e12e8e..c7eb6b5ee968 100644
--- a/pkgs/by-name/zv/zvbi/package.nix
+++ b/pkgs/by-name/zv/zvbi/package.nix
@@ -41,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
     tzdata
   ];
 
+  strictDeps = true;
+
   outputs = [
     "out"
     "dev"
