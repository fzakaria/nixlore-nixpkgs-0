From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nomadnet: init at 1.2.0
Date: Sun, 14 Jun 2026 17:14:11 +0000
Message-ID: <531723.patch.6b3c34197faa@nixpkgs.nixlore.dev>
In-Reply-To: <531723@nixpkgs.nixlore.dev>
References: <531723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531723/commits/6b3c34197faaebf25f079e985572b3b2ffe141e3
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nomadnet/package.nix | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pkgs/by-name/no/nomadnet/package.nix

diff --git a/pkgs/by-name/no/nomadnet/package.nix b/pkgs/by-name/no/nomadnet/package.nix
new file mode 100644
index 000000000000..94ed42e7f7d0
--- /dev/null
+++ b/pkgs/by-name/no/nomadnet/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.nomadnet
