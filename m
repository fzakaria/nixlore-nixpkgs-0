From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rss-bridge-cli: set pname
Date: Mon, 02 Feb 2026 23:30:47 +0000
Message-ID: <486418.patch.a92dda5901a9@nixpkgs.nixlore.dev>
In-Reply-To: <486418@nixpkgs.nixlore.dev>
References: <486418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486418/commits/a92dda5901a911b035138ff8fb01ffa2b8321a01
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rss-bridge-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rs/rss-bridge-cli/package.nix b/pkgs/by-name/rs/rss-bridge-cli/package.nix
index 33dcc91e3ef7..51b1fc079646 100644
--- a/pkgs/by-name/rs/rss-bridge-cli/package.nix
+++ b/pkgs/by-name/rs/rss-bridge-cli/package.nix
@@ -27,6 +27,8 @@ in
   ${phpBin} ${rss-bridge}/index.php "$@"
 '').overrideAttrs
   (oldAttrs: {
+    pname = "rss-bridge-cli";
+
     version = rss-bridge.version;
 
     meta = {
