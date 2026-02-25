From: "Elias Hanelt" <eliash@beecorp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] spike-signalhound: enable strictDeps and __structuredAttrs (NPV-164, NPV-166)
Date: Wed, 25 Feb 2026 23:56:54 +0000
Message-ID: <494195.patch.e12ac6264b9d@nixpkgs.nixlore.dev>
In-Reply-To: <494195@nixpkgs.nixlore.dev>
References: <494195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494195/commits/e12ac6264b9d10fb29a36ad37554f9ab9618d2f2
X-GitHub-Login: beeelias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spike-signalhound/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sp/spike-signalhound/package.nix b/pkgs/by-name/sp/spike-signalhound/package.nix
index 82cd7e14c1b3..77283d2a0f55 100644
--- a/pkgs/by-name/sp/spike-signalhound/package.nix
+++ b/pkgs/by-name/sp/spike-signalhound/package.nix
@@ -37,6 +37,9 @@ stdenv.mkDerivation (
     pname = "spike-signalhound";
     version = "4.0.11";
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
     src = fetchurl {
       url = "https://signalhound.com/sigdownloads/Spike/Spike%28Ubuntu22.04x64%29_${versionUnderscored}.zip";
       hash = "sha256-5zM8TMJOt9w8s+feeuOOFXrnUe7JZu8SBdiBshp/qTo=";
