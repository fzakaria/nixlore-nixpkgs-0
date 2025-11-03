From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] click-man: init at 0.5.2
Date: Mon, 03 Nov 2025 14:44:35 +0000
Message-ID: <458126.patch.a18a85271d01@nixpkgs.nixlore.dev>
In-Reply-To: <458126@nixpkgs.nixlore.dev>
References: <458126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458126/commits/a18a85271d01b0eb9e635d5b7dc242aa0b2f1871
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/click-man/package.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/by-name/cl/click-man/package.nix

diff --git a/pkgs/by-name/cl/click-man/package.nix b/pkgs/by-name/cl/click-man/package.nix
new file mode 100644
index 000000000000..f3917a21d1c7
--- /dev/null
+++ b/pkgs/by-name/cl/click-man/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication click-man
