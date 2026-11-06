From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spdlog: enable structuredAttrs
Date: Fri, 06 Nov 2026 17:05:48 +0000
Message-ID: <584089.patch.c90b0385f4fb@nixpkgs.nixlore.dev>
In-Reply-To: <584089@nixpkgs.nixlore.dev>
References: <584089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584089/commits/c90b0385f4fb8707ce0ea6257d45c14e46056b89
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spdlog/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sp/spdlog/package.nix b/pkgs/by-name/sp/spdlog/package.nix
index 551b26257a5b..207fc51e79b9 100644
--- a/pkgs/by-name/sp/spdlog/package.nix
+++ b/pkgs/by-name/sp/spdlog/package.nix
@@ -68,6 +68,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  __structuredAttrs = true;
+
   passthru = {
     tests = {
       inherit bear tiledb;
