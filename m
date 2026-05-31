From: "user12xxxxxx" <nauteshkanojiya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tetro-tui: enable structured attrs
Date: Sun, 31 May 2026 08:49:29 +0000
Message-ID: <526254.patch.576b68014bd4@nixpkgs.nixlore.dev>
In-Reply-To: <526254@nixpkgs.nixlore.dev>
References: <526254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526254/commits/576b68014bd488415334dae46789d928926bbbcf
X-GitHub-Login: user12xxxxxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetro-tui/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/te/tetro-tui/package.nix b/pkgs/by-name/te/tetro-tui/package.nix
index 8ba2e9ed4c1c..6817be5bf5df 100644
--- a/pkgs/by-name/te/tetro-tui/package.nix
+++ b/pkgs/by-name/te/tetro-tui/package.nix
@@ -1,6 +1,8 @@
 { lib, rustPlatform, fetchFromGitHub }:
 
 rustPlatform.buildRustPackage rec {
+  __structuredAttrs = true;
+
   pname = "tetro-tui";
   version = "3.5.2";
 
