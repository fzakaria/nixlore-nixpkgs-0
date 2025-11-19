From: "noiioiu" <noiioiu@cocaine.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] snappy-topology: init at 3.2 Co-authored-by: Alex Epelde <alex@epelde.net>
Date: Wed, 19 Nov 2025 16:57:15 +0000
Message-ID: <463237.patch.5b8fe5f2ad10@nixpkgs.nixlore.dev>
In-Reply-To: <463237@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237/commits/5b8fe5f2ad10ec287e58e42a1c8957e9cdfa24e0
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snappy-topology/package.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/by-name/sn/snappy-topology/package.nix

diff --git a/pkgs/by-name/sn/snappy-topology/package.nix b/pkgs/by-name/sn/snappy-topology/package.nix
new file mode 100644
index 000000000000..7b86cbc394f1
--- /dev/null
+++ b/pkgs/by-name/sn/snappy-topology/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.snappy
