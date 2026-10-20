From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxdmcp: enable structuredAttrs
Date: Tue, 20 Oct 2026 11:11:03 +0000
Message-ID: <576344.patch.4cdec8ce6699@nixpkgs.nixlore.dev>
In-Reply-To: <576344@nixpkgs.nixlore.dev>
References: <576344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576344/commits/4cdec8ce6699c6300284f3c2d137096f047abe83
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxdmcp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxdmcp/package.nix b/pkgs/by-name/li/libxdmcp/package.nix
index 974b02424756..2df4f8c090e1 100644
--- a/pkgs/by-name/li/libxdmcp/package.nix
+++ b/pkgs/by-name/li/libxdmcp/package.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "X Display Manager Control Protocol library";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxdmcp";
