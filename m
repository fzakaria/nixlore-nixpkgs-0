From: "Fede Barcelona" <fede_rico_94@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] schemathesis: init at 4.19.0
Date: Fri, 22 May 2026 09:14:04 +0000
Message-ID: <522967.patch.b0f560be8120@nixpkgs.nixlore.dev>
In-Reply-To: <522967@nixpkgs.nixlore.dev>
References: <522967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522967/commits/b0f560be812017c3a4988157f8a1f413d12777f5
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schemathesis/package.nix | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pkgs/by-name/sc/schemathesis/package.nix

diff --git a/pkgs/by-name/sc/schemathesis/package.nix b/pkgs/by-name/sc/schemathesis/package.nix
new file mode 100644
index 000000000000..8ab8d2a9b566
--- /dev/null
+++ b/pkgs/by-name/sc/schemathesis/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.schemathesis
