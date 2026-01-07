From: "Carsen Klock" <carsenk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Update pkgs/by-name/ma/mactop/package.nix
Date: Wed, 07 Jan 2026 09:59:05 +0000
Message-ID: <477686.patch.bd4bb7f9380b@nixpkgs.nixlore.dev>
In-Reply-To: <477686@nixpkgs.nixlore.dev>
References: <477686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477686/commits/bd4bb7f9380b54626a92ad4a516156866bf9d62d
X-GitHub-Login: metaspartan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: İlkecan Bozdoğan <ilkecan@protonmail.com>
---
 pkgs/by-name/ma/mactop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/mactop/package.nix b/pkgs/by-name/ma/mactop/package.nix
index cba55e127055..e4c43224e869 100644
--- a/pkgs/by-name/ma/mactop/package.nix
+++ b/pkgs/by-name/ma/mactop/package.nix
@@ -31,6 +31,8 @@ buildGoModule (finalAttrs: {
 
   versionCheckProgramArg = "--version";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Terminal-based monitoring tool 'top' designed to display real-time metrics for Apple Silicon chips";
     homepage = "https://github.com/metaspartan/mactop";
