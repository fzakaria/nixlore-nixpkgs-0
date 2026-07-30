From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] martian-mono: strictDeps, structuredAttrs
Date: Thu, 30 Jul 2026 07:34:28 +0000
Message-ID: <547332.patch.85363415aec3@nixpkgs.nixlore.dev>
In-Reply-To: <547332@nixpkgs.nixlore.dev>
References: <547332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547332/commits/85363415aec3cbcbe1daffff32f30d0e117e3951
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/martian-mono/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/martian-mono/package.nix b/pkgs/by-name/ma/martian-mono/package.nix
index 1ab9718833ef..82a0da30620b 100644
--- a/pkgs/by-name/ma/martian-mono/package.nix
+++ b/pkgs/by-name/ma/martian-mono/package.nix
@@ -15,6 +15,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     "webfont"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "evilmartians";
     repo = "mono";
