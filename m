From: "twoneis" <git@chpu.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osmium: fix update script
Date: Sun, 10 May 2026 17:06:05 +0000
Message-ID: <518772.patch.7afa8e7e0df6@nixpkgs.nixlore.dev>
In-Reply-To: <518772@nixpkgs.nixlore.dev>
References: <518772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518772/commits/7afa8e7e0df6c726dd35f08750c0f7bb873a1bfd
X-GitHub-Login: twoneis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmium/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/os/osmium/package.nix b/pkgs/by-name/os/osmium/package.nix
index b36d9ad1aeff..f089ea9b23b8 100644
--- a/pkgs/by-name/os/osmium/package.nix
+++ b/pkgs/by-name/os/osmium/package.nix
@@ -112,7 +112,7 @@ stdenv.mkDerivation rec {
       ];
       text = ''
         version="$(curl -s https://updater.osmium.chat/alpha-linux.yml | yq .version)"
-        update-source-version osmium "${version}"
+        update-source-version osmium "$version"
       '';
     });
   };
