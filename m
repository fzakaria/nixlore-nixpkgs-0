From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpipeline: enable strictDeps, enable structuredAttrs
Date: Thu, 12 Nov 2026 18:02:59 +0000
Message-ID: <587289.patch.7510007fb41a@nixpkgs.nixlore.dev>
In-Reply-To: <587289@nixpkgs.nixlore.dev>
References: <587289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587289/commits/7510007fb41a36705858ee97f4c3f26d771684ba
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpipeline/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libpipeline/package.nix b/pkgs/by-name/li/libpipeline/package.nix
index 9de45b81e919..526940890e91 100644
--- a/pkgs/by-name/li/libpipeline/package.nix
+++ b/pkgs/by-name/li/libpipeline/package.nix
@@ -20,6 +20,9 @@ stdenv.mkDerivation (finalAttrs: {
   # https://git.savannah.gnu.org/cgit/config.git/commit/?id=e4786449e1c26716e3f9ea182caf472e4dbc96e0
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     homepage = "http://libpipeline.nongnu.org";
     description = "C library for manipulating pipelines of subprocesses in a flexible and convenient way";
