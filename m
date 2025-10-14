From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] json-repair: init from python3Packages.json-repair
Date: Tue, 14 Oct 2025 07:20:38 +0000
Message-ID: <451895.patch.75a4592d89f3@nixpkgs.nixlore.dev>
In-Reply-To: <451895@nixpkgs.nixlore.dev>
References: <451895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451895/commits/75a4592d89f39e2d3999b6894192ced8bdb2c529
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/json-repair/package.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/by-name/js/json-repair/package.nix

diff --git a/pkgs/by-name/js/json-repair/package.nix b/pkgs/by-name/js/json-repair/package.nix
new file mode 100644
index 000000000000..ee22b3f3bb26
--- /dev/null
+++ b/pkgs/by-name/js/json-repair/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication json-repair
