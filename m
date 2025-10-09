From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hepmc2: fix minimum cmake version error
Date: Thu, 09 Oct 2025 14:24:28 +0000
Message-ID: <450316.patch.8cfb5f220b47@nixpkgs.nixlore.dev>
In-Reply-To: <450316@nixpkgs.nixlore.dev>
References: <450316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450316/commits/8cfb5f220b4791ce4f3472fec6e03c5a61e75c49
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hepmc2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/he/hepmc2/package.nix b/pkgs/by-name/he/hepmc2/package.nix
index 6944031910ed..fcf852d8f3f5 100644
--- a/pkgs/by-name/he/hepmc2/package.nix
+++ b/pkgs/by-name/he/hepmc2/package.nix
@@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-Dmomentum:STRING=GEV"
     "-Dlength:STRING=MM"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
   ];
 
   meta = with lib; {
