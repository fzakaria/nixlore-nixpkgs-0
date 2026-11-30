From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] conky: enable structuredAttrs
Date: Mon, 30 Nov 2026 10:36:06 +0000
Message-ID: <595501.patch.f0b7e5ea2e5a@nixpkgs.nixlore.dev>
In-Reply-To: <595501@nixpkgs.nixlore.dev>
References: <595501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595501/commits/f0b7e5ea2e5a995a577621b9df778d034af933f8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conky/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/conky/package.nix b/pkgs/by-name/co/conky/package.nix
index 6a835504d3ee..934aa9659004 100644
--- a/pkgs/by-name/co/conky/package.nix
+++ b/pkgs/by-name/co/conky/package.nix
@@ -193,6 +193,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://conky.cc";
     changelog = "https://github.com/brndnmtthws/conky/releases/tag/${finalAttrs.src.tag}";
