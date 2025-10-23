From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] slob: init at ${python3Packages.slob.version}
Date: Thu, 23 Oct 2025 17:26:10 +0000
Message-ID: <454973.patch.74c564e9a579@nixpkgs.nixlore.dev>
In-Reply-To: <454973@nixpkgs.nixlore.dev>
References: <454973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454973/commits/74c564e9a57923a0c708900c6414bfcf36df3d4b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slob/package.nix | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 pkgs/by-name/sl/slob/package.nix

diff --git a/pkgs/by-name/sl/slob/package.nix b/pkgs/by-name/sl/slob/package.nix
new file mode 100644
index 000000000000..338e7bff9b1e
--- /dev/null
+++ b/pkgs/by-name/sl/slob/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.slob
