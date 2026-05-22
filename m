From: "Elias Hanelt" <eliash@beecorp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stm32cubeprogrammer: enable strictDeps and __structuredAttrs (NPV-164, NPV-166)
Date: Fri, 22 May 2026 20:54:19 +0000
Message-ID: <523151.patch.86fcceda2764@nixpkgs.nixlore.dev>
In-Reply-To: <523151@nixpkgs.nixlore.dev>
References: <523151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523151/commits/86fcceda27642d95860ed067b3eb50b812019ef3
X-GitHub-Login: beeelias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stm32cubeprogrammer/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/st/stm32cubeprogrammer/package.nix b/pkgs/by-name/st/stm32cubeprogrammer/package.nix
index 7c3d761f5a4c..b067e4872949 100644
--- a/pkgs/by-name/st/stm32cubeprogrammer/package.nix
+++ b/pkgs/by-name/st/stm32cubeprogrammer/package.nix
@@ -43,6 +43,9 @@ let
     pname = "stm32cubeprogrammer-unwrapped";
     inherit version;
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
     src = requireFile {
       name = "SetupSTM32CubeProgrammer_linux_64.zip";
       sha256 = "fffa017abb4da14582e129aa9a1e4f87e6d0719a3cb950c0184f4cb48ab60aa7";
