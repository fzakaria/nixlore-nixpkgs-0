From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atopile: init from python3Packages.atopile
Date: Fri, 03 Oct 2025 16:34:35 +0000
Message-ID: <448280.patch.2e8a3422f486@nixpkgs.nixlore.dev>
In-Reply-To: <448280@nixpkgs.nixlore.dev>
References: <448280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448280/commits/2e8a3422f4866ccc85fa431ad804bf3426084cc9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atopile/package.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/by-name/at/atopile/package.nix

diff --git a/pkgs/by-name/at/atopile/package.nix b/pkgs/by-name/at/atopile/package.nix
new file mode 100644
index 000000000000..12012cdceb16
--- /dev/null
+++ b/pkgs/by-name/at/atopile/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication atopile
