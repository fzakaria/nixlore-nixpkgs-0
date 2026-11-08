From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hdf5: set strictDeps & __structuredAttrs
Date: Sun, 08 Nov 2026 16:42:30 +0000
Message-ID: <584996.patch.fafb16ab5f9d@nixpkgs.nixlore.dev>
In-Reply-To: <584996@nixpkgs.nixlore.dev>
References: <584996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584996/commits/fafb16ab5f9df7b74300a206bbe2429dd7df2b34
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/hd/hdf5/package.nix b/pkgs/by-name/hd/hdf5/package.nix
index cb9b6c897c36..7c42d7c98618 100644
--- a/pkgs/by-name/hd/hdf5/package.nix
+++ b/pkgs/by-name/hd/hdf5/package.nix
@@ -63,6 +63,9 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   passthru = {
     inherit
       cppSupport
