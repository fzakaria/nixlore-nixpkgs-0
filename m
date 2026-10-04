From: =?utf-8?q?David_S=C3=A1nchez?= <davidslt+git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nu_scripts: 0-unstable-2026-07-19 -> 0-unstable-2026-10-02
Date: Sun, 04 Oct 2026 00:13:26 +0000
Message-ID: <570005.patch.35a212eb25e9@nixpkgs.nixlore.dev>
In-Reply-To: <570005@nixpkgs.nixlore.dev>
References: <570005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570005/commits/35a212eb25e9ba0a61e077e3550af95005c197b4
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds share/nu_scripts/abbreviations/ (nushell/nu_scripts#1275), along with the uv-completions and git-completions updates.
---
 pkgs/by-name/nu/nu_scripts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nu_scripts/package.nix b/pkgs/by-name/nu/nu_scripts/package.nix
index 64fc9cbc5d68..c03968d36902 100644
--- a/pkgs/by-name/nu/nu_scripts/package.nix
+++ b/pkgs/by-name/nu/nu_scripts/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "nu_scripts";
-  version = "0-unstable-2026-07-19";
+  version = "0-unstable-2026-10-02";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = "nu_scripts";
-    rev = "381eb7577705b00bea437da7c0439c39ff05f06b";
-    hash = "sha256-b4/JOcpUa2BittwZz/w3IPUik4QPlpqcgc2dgDDbb1E=";
+    rev = "3ffc5aa43194bb4d5295dec9fbf0a18b3a2dddfc";
+    hash = "sha256-/6nbTNfpkNRUJcXnQKw9yrm3UAvgfUoyKbNRUkQAfPY=";
   };
 
   nativeBuildInputs = [ installAgentSkills ];
