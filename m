From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pyglossary: init at 5.1.1
Date: Wed, 22 Oct 2025 08:05:19 +0000
Message-ID: <454478.patch.1d1ce10813f7@nixpkgs.nixlore.dev>
In-Reply-To: <454478@nixpkgs.nixlore.dev>
References: <454478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454478/commits/1d1ce10813f73dc514fb53bad4dedcb02fe172e6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyglossary/package.nix | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 pkgs/by-name/py/pyglossary/package.nix

diff --git a/pkgs/by-name/py/pyglossary/package.nix b/pkgs/by-name/py/pyglossary/package.nix
new file mode 100644
index 000000000000..8c96c385d8a2
--- /dev/null
+++ b/pkgs/by-name/py/pyglossary/package.nix
@@ -0,0 +1,5 @@
+{
+  python3,
+}:
+
+python3.pkgs.toPythonApplication python3.pkgs.pyglossary
