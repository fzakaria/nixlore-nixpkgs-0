From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sendspin: add top-level alias for the python package
Date: Sun, 08 Nov 2026 13:48:21 +0000
Message-ID: <584951.patch.d5bae6063349@nixpkgs.nixlore.dev>
In-Reply-To: <584951@nixpkgs.nixlore.dev>
References: <584951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584951/commits/d5bae6063349e110d8981709f554af1842afa42b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sendspin/package.nix | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pkgs/by-name/se/sendspin/package.nix

diff --git a/pkgs/by-name/se/sendspin/package.nix b/pkgs/by-name/se/sendspin/package.nix
new file mode 100644
index 000000000000..ac9ef2c73308
--- /dev/null
+++ b/pkgs/by-name/se/sendspin/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+with python3Packages;
+toPythonApplication sendspin
