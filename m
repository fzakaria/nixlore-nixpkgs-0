From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] paperless-ngx: relax zxing-cpp dependency
Date: Tue, 23 Jun 2026 16:03:46 +0000
Message-ID: <534631.patch.c5481d89f4cf@nixpkgs.nixlore.dev>
In-Reply-To: <534631@nixpkgs.nixlore.dev>
References: <534631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534631/commits/c5481d89f4cf59cf31778df354243fe40b6bdfeb
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 16b687473ea1..9d30558c2bcc 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -122,6 +122,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "scikit-learn"
     "tika-client"
     "tqdm"
+    "zxing-cpp"
     # requested by maintainer
     "imap-tools"
     "ocrmypdf"
