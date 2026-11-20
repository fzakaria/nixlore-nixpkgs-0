From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] harfbuzz: enable structuredAttrs
Date: Fri, 20 Nov 2026 13:27:35 +0000
Message-ID: <590860.patch.6b20f2687063@nixpkgs.nixlore.dev>
In-Reply-To: <590860@nixpkgs.nixlore.dev>
References: <590860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590860/commits/6b20f26870638b5e14ff4e6ce9c1af68c1e3eacc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harfbuzz/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ha/harfbuzz/package.nix b/pkgs/by-name/ha/harfbuzz/package.nix
index 90bc134b5a57..52927065eab8 100644
--- a/pkgs/by-name/ha/harfbuzz/package.nix
+++ b/pkgs/by-name/ha/harfbuzz/package.nix
@@ -155,6 +155,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "OpenType text shaping engine";
     homepage = "https://harfbuzz.github.io/";
