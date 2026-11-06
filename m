From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libdatrie: enable strictDeps
Date: Fri, 06 Nov 2026 17:41:18 +0000
Message-ID: <584105.patch.e8c2d159996f@nixpkgs.nixlore.dev>
In-Reply-To: <584105@nixpkgs.nixlore.dev>
References: <584105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584105/commits/e8c2d159996f422f475609cb829ce0a828111d4e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdatrie/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libdatrie/package.nix b/pkgs/by-name/li/libdatrie/package.nix
index 4403f1cf1cca..485b8f39c490 100644
--- a/pkgs/by-name/li/libdatrie/package.nix
+++ b/pkgs/by-name/li/libdatrie/package.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libiconv ];
 
+  strictDeps = true;
+
   preAutoreconf =
     let
       reports = "https://github.com/tlwg/libdatrie/issues";
