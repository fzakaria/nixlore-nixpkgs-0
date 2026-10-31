From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/32] soapybladerf: set strictDeps & __structuredAttrs
Date: Sat, 31 Oct 2026 12:31:30 +0000
Message-ID: <581390.patch.e2fe5d2ae8e1@nixpkgs.nixlore.dev>
In-Reply-To: <581390@nixpkgs.nixlore.dev>
References: <581390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581390/commits/e2fe5d2ae8e141cc79c57bcf46043037ba699416
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapybladerf/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/so/soapybladerf/package.nix b/pkgs/by-name/so/soapybladerf/package.nix
index 518409559758..316a6748b6c2 100644
--- a/pkgs/by-name/so/soapybladerf/package.nix
+++ b/pkgs/by-name/so/soapybladerf/package.nix
@@ -27,6 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
