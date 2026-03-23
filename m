From: "Christoph Hollizeck" <christoph.hollizeck@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] microsoft-edge: change update-script to also bump the edgedriver
Date: Mon, 23 Mar 2026 17:22:48 +0000
Message-ID: <502731.patch.00e68a9d9e71@nixpkgs.nixlore.dev>
In-Reply-To: <502731@nixpkgs.nixlore.dev>
References: <502731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502731/commits/00e68a9d9e71988d344113a5ce44244515e9409e
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microsoft-edge/update.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mi/microsoft-edge/update.py b/pkgs/by-name/mi/microsoft-edge/update.py
index e6c8b344d37b..d2298c382e6f 100755
--- a/pkgs/by-name/mi/microsoft-edge/update.py
+++ b/pkgs/by-name/mi/microsoft-edge/update.py
@@ -40,6 +40,7 @@ def write_expression():
         "upstream_version"
     )
     os.system(f'update-source-version microsoft-edge "{version}"')
+    os.system(f'update-source-version msedgedriver "{version}"')
 
 
 write_expression()
