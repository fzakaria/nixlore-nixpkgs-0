From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] s3cmd: Enable __structuredAttrs
Date: Thu, 23 Jul 2026 18:09:40 +0000
Message-ID: <544946.patch.a13d2b47ad68@nixpkgs.nixlore.dev>
In-Reply-To: <544946@nixpkgs.nixlore.dev>
References: <544946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544946/commits/a13d2b47ad68dd8e7500897ad6224527785794e9
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s3/s3cmd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/s3/s3cmd/package.nix b/pkgs/by-name/s3/s3cmd/package.nix
index 42a0a9d2b3aa..8e9b4f8cfcce 100644
--- a/pkgs/by-name/s3/s3cmd/package.nix
+++ b/pkgs/by-name/s3/s3cmd/package.nix
@@ -9,6 +9,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "2.4.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "s3tools";
     repo = "s3cmd";
