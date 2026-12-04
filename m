From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] serd: enable strictDeps
Date: Fri, 04 Dec 2026 14:32:47 +0000
Message-ID: <597519.patch.d841238c685f@nixpkgs.nixlore.dev>
In-Reply-To: <597519@nixpkgs.nixlore.dev>
References: <597519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597519/commits/d841238c685fb2f6a2ff3ec6fef110fbe45ab52b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/serd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/se/serd/package.nix b/pkgs/by-name/se/serd/package.nix
index 0f031a09fc08..6757e33f2187 100644
--- a/pkgs/by-name/se/serd/package.nix
+++ b/pkgs/by-name/se/serd/package.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
     sphinxygen
   ];
 
+  strictDeps = true;
+
   postPatch = ''
     patchShebangs .
   '';
