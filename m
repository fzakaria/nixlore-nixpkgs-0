From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] modal: init at 1.5.2
Date: Fri, 17 Jul 2026 02:11:17 +0000
Message-ID: <542786.patch.31d109128a24@nixpkgs.nixlore.dev>
In-Reply-To: <542786@nixpkgs.nixlore.dev>
References: <542786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542786/commits/31d109128a24e1ae0022716f936e24ec267721ba
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/mo/modal/package.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/by-name/mo/modal/package.nix

diff --git a/pkgs/by-name/mo/modal/package.nix b/pkgs/by-name/mo/modal/package.nix
new file mode 100644
index 000000000000..40f1008f2f06
--- /dev/null
+++ b/pkgs/by-name/mo/modal/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication modal
