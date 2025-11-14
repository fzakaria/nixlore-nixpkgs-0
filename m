From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fava: reinstate package
Date: Fri, 14 Nov 2025 20:56:47 +0000
Message-ID: <461703.patch.365626ef3ffe@nixpkgs.nixlore.dev>
In-Reply-To: <461703@nixpkgs.nixlore.dev>
References: <461703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461703/commits/365626ef3ffedae00a0e0153b9b63f67d1c83cfb
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After moving it to `python3Packages`.
---
 pkgs/by-name/fa/fava/package.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/by-name/fa/fava/package.nix

diff --git a/pkgs/by-name/fa/fava/package.nix b/pkgs/by-name/fa/fava/package.nix
new file mode 100644
index 000000000000..a7bc173cc7f5
--- /dev/null
+++ b/pkgs/by-name/fa/fava/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.fava
