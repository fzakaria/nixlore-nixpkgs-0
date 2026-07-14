From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skypilot: add orjson to dependencies
Date: Tue, 14 Jul 2026 03:13:38 +0000
Message-ID: <541670.patch.48d7193846b8@nixpkgs.nixlore.dev>
In-Reply-To: <541670@nixpkgs.nixlore.dev>
References: <541670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541670/commits/48d7193846b8402eb2e36f7f0f0b3a97330bcadd
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skypilot/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sk/skypilot/package.nix b/pkgs/by-name/sk/skypilot/package.nix
index 7dca34a57abf..75fe6a325923 100644
--- a/pkgs/by-name/sk/skypilot/package.nix
+++ b/pkgs/by-name/sk/skypilot/package.nix
@@ -78,6 +78,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       jinja2
       jsonschema
       networkx
+      orjson
       packaging
       pandas
       paramiko
