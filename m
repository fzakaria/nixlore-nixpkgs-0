From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] roadtools: init at 0.0.2
Date: Thu, 11 Jun 2026 14:21:44 +0000
Message-ID: <530745.patch.0e8f6c0da910@nixpkgs.nixlore.dev>
In-Reply-To: <530745@nixpkgs.nixlore.dev>
References: <530745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530745/commits/0e8f6c0da910221e3aecc7072e7875b4d937bfd4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roadtools/package.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/by-name/ro/roadtools/package.nix

diff --git a/pkgs/by-name/ro/roadtools/package.nix b/pkgs/by-name/ro/roadtools/package.nix
new file mode 100644
index 000000000000..c3c59509fd82
--- /dev/null
+++ b/pkgs/by-name/ro/roadtools/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication roadtools
