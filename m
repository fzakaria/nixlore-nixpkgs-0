From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] paperless-ngx{,-beta}: enable __structuredAttrs
Date: Thu, 07 May 2026 00:03:50 +0000
Message-ID: <517478.patch.09e3c1c0699d@nixpkgs.nixlore.dev>
In-Reply-To: <517478@nixpkgs.nixlore.dev>
References: <517478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517478/commits/09e3c1c0699dc8f81125e66a001f622333af49d9
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index ad7dad7afa95..34da8d0ec2f9 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -78,6 +78,8 @@ python.pkgs.buildPythonApplication (
 
     version = "2.20.15";
 
+    __structuredAttrs = true;
+
     src = fetchFromGitHub {
       owner = "paperless-ngx";
       repo = "paperless-ngx";
