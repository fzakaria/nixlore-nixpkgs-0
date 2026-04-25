From: "Joaqim Planstedt" <mail@joaqim.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ntfyr: add strictDeps and __structuredAttrs
Date: Sat, 25 Apr 2026 17:44:13 +0000
Message-ID: <513415.patch.9a660bc0396d@nixpkgs.nixlore.dev>
In-Reply-To: <513415@nixpkgs.nixlore.dev>
References: <513415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513415/commits/9a660bc0396da6719fe57201b5a922b94f585b30
X-GitHub-Login: Joaqim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (model claude-opus-4-7)
---
 pkgs/by-name/nt/ntfyr/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/nt/ntfyr/package.nix b/pkgs/by-name/nt/ntfyr/package.nix
index b6140e3ba3d8..dc3972c654a7 100644
--- a/pkgs/by-name/nt/ntfyr/package.nix
+++ b/pkgs/by-name/nt/ntfyr/package.nix
@@ -62,6 +62,9 @@ stdenv.mkDerivation {
 
   passthru.updateScript = nix-update-script { };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = "Linux desktop client for ntfy.sh with GTK4";
     longDescription = ''
