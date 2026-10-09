From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gftools: init top-level package using `toPythonApplication`
Date: Fri, 09 Oct 2026 17:14:47 +0000
Message-ID: <572189.patch.6f6ee9d8eec0@nixpkgs.nixlore.dev>
In-Reply-To: <572189@nixpkgs.nixlore.dev>
References: <572189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572189/commits/6f6ee9d8eec0c99dfc4f52d676d60463576d2fc7
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gftools is also used as an application, not only as a library.

https://nixos.org/manual/nixpkgs/unstable/#topythonapplication-function
---
 pkgs/by-name/gf/gftools/package.nix | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pkgs/by-name/gf/gftools/package.nix

diff --git a/pkgs/by-name/gf/gftools/package.nix b/pkgs/by-name/gf/gftools/package.nix
new file mode 100644
index 000000000000..63cfe3d82a96
--- /dev/null
+++ b/pkgs/by-name/gf/gftools/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.gftools
