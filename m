From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libyaml: enable strictDeps, enable structuredAttrs
Date: Tue, 20 Oct 2026 11:30:40 +0000
Message-ID: <576359.patch.e53cfe19b52e@nixpkgs.nixlore.dev>
In-Reply-To: <576359@nixpkgs.nixlore.dev>
References: <576359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576359/commits/e53cfe19b52e941064c49f3ff349e18265612f37
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libyaml/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libyaml/package.nix b/pkgs/by-name/li/libyaml/package.nix
index 383201dad3af..a979fb7f3209 100644
--- a/pkgs/by-name/li/libyaml/package.nix
+++ b/pkgs/by-name/li/libyaml/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://pyyaml.org/";
     description = "YAML 1.1 parser and emitter written in C";
