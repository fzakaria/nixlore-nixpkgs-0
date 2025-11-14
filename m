From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fava-investor: init
Date: Fri, 14 Nov 2025 22:52:27 +0000
Message-ID: <461746.patch.314229e41713@nixpkgs.nixlore.dev>
In-Reply-To: <461746@nixpkgs.nixlore.dev>
References: <461746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461746/commits/314229e4171377451e6cadef496a48e3e86473dc
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fava-investor/package.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/by-name/fa/fava-investor/package.nix

diff --git a/pkgs/by-name/fa/fava-investor/package.nix b/pkgs/by-name/fa/fava-investor/package.nix
new file mode 100644
index 000000000000..10f1ea23fd7c
--- /dev/null
+++ b/pkgs/by-name/fa/fava-investor/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.fava-investor
