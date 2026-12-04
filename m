From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lilv: enable structuredAttrs
Date: Fri, 04 Dec 2026 14:55:07 +0000
Message-ID: <597530.patch.02ef794aebb2@nixpkgs.nixlore.dev>
In-Reply-To: <597530@nixpkgs.nixlore.dev>
References: <597530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597530/commits/02ef794aebb26b7746dde668755351cb4869c686
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lilv/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/lilv/package.nix b/pkgs/by-name/li/lilv/package.nix
index 01bfacd280d2..79e60945b8f4 100644
--- a/pkgs/by-name/li/lilv/package.nix
+++ b/pkgs/by-name/li/lilv/package.nix
@@ -76,6 +76,8 @@ stdenv.mkDerivation rec {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "http://drobilla.net/software/lilv";
     changelog = "https://gitlab.com/lv2/lilv/-/blob/v${version}/NEWS";
