From: "noiioiu" <noiioiu@cocaine.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] snappy-topology: init at 3.2 Co-authored-by: Alex Epelde <alex@epelde.net>
Date: Fri, 07 Nov 2025 16:48:54 +0000
Message-ID: <459510.patch.051b5c5d2e93@nixpkgs.nixlore.dev>
In-Reply-To: <459510@nixpkgs.nixlore.dev>
References: <459510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459510/commits/051b5c5d2e93d2c870087ec4c51e5e14ea558afd
X-GitHub-Login: alejo7797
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
