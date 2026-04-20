From: "Marijn Kneppers" <marijnkneppers@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] squawker-vpn: Set required attrs
Date: Mon, 20 Apr 2026 19:31:44 +0000
Message-ID: <511846.patch.1a337c2945fb@nixpkgs.nixlore.dev>
In-Reply-To: <511846@nixpkgs.nixlore.dev>
References: <511846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511846/commits/1a337c2945fb9f89f5b31b4d2c4895e694f3aae8
X-GitHub-Login: mandar1jn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/squawker-vpn/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sq/squawker-vpn/package.nix b/pkgs/by-name/sq/squawker-vpn/package.nix
index bcc34f149244..860f7b76383f 100644
--- a/pkgs/by-name/sq/squawker-vpn/package.nix
+++ b/pkgs/by-name/sq/squawker-vpn/package.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   unpackCmd = "dpkg -x $curSrc source";
 
+  __structuredAttrs = true;
+  strictDeps = true;
   nativeBuildInputs = [
     dpkg
   ];
