From: "pcboy" <david.hagege@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] harlequin: relax textual-fastdatatable
Date: Mon, 24 Aug 2026 04:02:40 +0000
Message-ID: <555935.patch.44e5ec61dcaf@nixpkgs.nixlore.dev>
In-Reply-To: <555935@nixpkgs.nixlore.dev>
References: <555935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555935/commits/44e5ec61dcafbf57450f51865cb9a641bcb29467
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harlequin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index 6e0ea05f5e84..8ec80a3924f1 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -32,6 +32,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "click"
     "questionary"
     "tomlkit"
+    "textual-fastdatatable"
   ];
   dependencies =
     with python3Packages;
