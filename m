From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tpm2-pkcs11-abrmd: init at 1.9.2
Date: Wed, 29 Oct 2025 21:48:46 +0000
Message-ID: <456827.patch.56a7a7986653@nixpkgs.nixlore.dev>
In-Reply-To: <456827@nixpkgs.nixlore.dev>
References: <456827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456827/commits/56a7a7986653edea55145252e80e565878e296f2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 43ade2f51fab344cfd27ee8ca4a20ea4ed8d6499)
---
 pkgs/by-name/tp/tpm2-pkcs11-abrmd/package.nix | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 pkgs/by-name/tp/tpm2-pkcs11-abrmd/package.nix

diff --git a/pkgs/by-name/tp/tpm2-pkcs11-abrmd/package.nix b/pkgs/by-name/tp/tpm2-pkcs11-abrmd/package.nix
new file mode 100644
index 000000000000..ea2188da5a0b
--- /dev/null
+++ b/pkgs/by-name/tp/tpm2-pkcs11-abrmd/package.nix
@@ -0,0 +1,5 @@
+{
+  tpm2-pkcs11,
+  ...
+}@args:
+tpm2-pkcs11.abrmd.override args
