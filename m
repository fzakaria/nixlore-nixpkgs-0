From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prichehist: use 'toPythonApplication'
Date: Sat, 04 Apr 2026 23:48:37 +0000
Message-ID: <506791.patch.8ea4f3c2cc81@nixpkgs.nixlore.dev>
In-Reply-To: <506791@nixpkgs.nixlore.dev>
References: <506791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506791/commits/8ea4f3c2cc818fe0406027ae8e1f5faaf3c0ca1c
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pairing with the previous commit which moved the package definition
inside `python3Packages`.
---
 pkgs/by-name/pr/pricehist/package.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/by-name/pr/pricehist/package.nix

diff --git a/pkgs/by-name/pr/pricehist/package.nix b/pkgs/by-name/pr/pricehist/package.nix
new file mode 100644
index 000000000000..72295b65be8a
--- /dev/null
+++ b/pkgs/by-name/pr/pricehist/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.pricehist
