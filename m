From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gtk3: enable strictDeps
Date: Sat, 21 Nov 2026 15:55:26 +0000
Message-ID: <591369.patch.b58ad0edfdce@nixpkgs.nixlore.dev>
In-Reply-To: <591369@nixpkgs.nixlore.dev>
References: <591369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591369/commits/b58ad0edfdcefa7acd5a6f417f9a164317bff2a9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtk3/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gt/gtk3/package.nix b/pkgs/by-name/gt/gtk3/package.nix
index cd16a9e5b312..c82ab825df6c 100644
--- a/pkgs/by-name/gt/gtk3/package.nix
+++ b/pkgs/by-name/gt/gtk3/package.nix
@@ -197,6 +197,8 @@ stdenv.mkDerivation (finalAttrs: {
     cups
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
     "-Dgtk_doc=${lib.boolToString withIntrospection}"
     "-Dtests=false"
