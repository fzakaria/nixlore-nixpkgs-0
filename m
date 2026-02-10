From: "mana-byte" <manaikilaut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ultralytics: init at 8.4.13
Date: Tue, 10 Feb 2026 14:18:48 +0000
Message-ID: <489101.patch.7985e0a27c35@nixpkgs.nixlore.dev>
In-Reply-To: <489101@nixpkgs.nixlore.dev>
References: <489101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489101/commits/7985e0a27c353a2d895bb82e2415b1041c5c743b
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ul/ultralytics/package.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/by-name/ul/ultralytics/package.nix

diff --git a/pkgs/by-name/ul/ultralytics/package.nix b/pkgs/by-name/ul/ultralytics/package.nix
new file mode 100644
index 000000000000..2fc93333b5ab
--- /dev/null
+++ b/pkgs/by-name/ul/ultralytics/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication ultralytics
