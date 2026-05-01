From: "Ryan Orendorff" <12442942+ryanorendorff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openfhe: enable __structuredAttrs
Date: Fri, 01 May 2026 22:05:09 +0000
Message-ID: <515636.patch.daa81a1e1aea@nixpkgs.nixlore.dev>
In-Reply-To: <515636@nixpkgs.nixlore.dev>
References: <515636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515636/commits/daa81a1e1aea2f69d1c8017817ad777f3d65cb57
X-GitHub-Login: ryanorendorff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openfhe/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openfhe/package.nix b/pkgs/by-name/op/openfhe/package.nix
index 3751a1472cfd..21af94b99be9 100644
--- a/pkgs/by-name/op/openfhe/package.nix
+++ b/pkgs/by-name/op/openfhe/package.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "openfhe";
   version = "1.5.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "openfheorg";
     repo = "openfhe-development";
