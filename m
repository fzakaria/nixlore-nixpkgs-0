From: "Silvio Ankermann" <silvio.ankermann@cloudandheat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] yaookctl: enable structuredAttrs
Date: Thu, 20 Aug 2026 11:25:18 +0000
Message-ID: <554666.patch.32a83148ac79@nixpkgs.nixlore.dev>
In-Reply-To: <554666@nixpkgs.nixlore.dev>
References: <554666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554666/commits/32a83148ac797d115010fc0f6f2a41fed54c5c4f
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaookctl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ya/yaookctl/package.nix b/pkgs/by-name/ya/yaookctl/package.nix
index 47f5bf8e6a8d..239a03c6a241 100644
--- a/pkgs/by-name/ya/yaookctl/package.nix
+++ b/pkgs/by-name/ya/yaookctl/package.nix
@@ -15,6 +15,8 @@ python3.pkgs.buildPythonApplication {
     hash = "sha256-/SXBwHO3Tf3YaefgFrvH0oc6+mYHjE9RySt7vLQuoiQ=";
   };
 
+  __structuredAttrs = true;
+
   pyproject = true;
   build-system = [ python3.pkgs.setuptools ];
 
