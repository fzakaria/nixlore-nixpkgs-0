From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] apr: enable strictDeps
Date: Mon, 23 Nov 2026 13:56:58 +0000
Message-ID: <592135.patch.9cc617e50a1f@nixpkgs.nixlore.dev>
In-Reply-To: <592135@nixpkgs.nixlore.dev>
References: <592135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592135/commits/9cc617e50a1fce4ee27fbd52fd722c1b1bd67411
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apr/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ap/apr/package.nix b/pkgs/by-name/ap/apr/package.nix
index 5aeb940a61a2..b3be49211adc 100644
--- a/pkgs/by-name/ap/apr/package.nix
+++ b/pkgs/by-name/ap/apr/package.nix
@@ -68,6 +68,8 @@ stdenv.mkDerivation (finalAttrs: {
   # - Regenerate for cross fix patch
   nativeBuildInputs = [ autoreconfHook ];
 
+  strictDeps = true;
+
   doCheck = true;
 
   enableParallelBuilding = true;
