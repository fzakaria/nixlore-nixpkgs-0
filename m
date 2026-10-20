From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] libdvdnav: modernize
Date: Tue, 20 Oct 2026 00:52:52 +0000
Message-ID: <576174.patch.e0faf755332b@nixpkgs.nixlore.dev>
In-Reply-To: <576174@nixpkgs.nixlore.dev>
References: <576174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576174/commits/e0faf755332b334959a8b6cc49a1a0a29bb4b6f9
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable __structuredAttrs/strictDeps.
---
 pkgs/by-name/li/libdvdnav/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libdvdnav/package.nix b/pkgs/by-name/li/libdvdnav/package.nix
index 12a5597b7afb..b549ea973cb3 100644
--- a/pkgs/by-name/li/libdvdnav/package.nix
+++ b/pkgs/by-name/li/libdvdnav/package.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libdvdnav";
   version = "7.0.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitLab {
     domain = "code.videolan.org";
