From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] yadmMinimal: init
Date: Mon, 04 May 2026 23:16:19 +0000
Message-ID: <516675.patch.879fd04e82db@nixpkgs.nixlore.dev>
In-Reply-To: <516675@nixpkgs.nixlore.dev>
References: <516675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516675/commits/879fd04e82db5294110a45e1d58d765a3bad22c0
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yadmMinimal/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)
 create mode 100644 pkgs/by-name/ya/yadmMinimal/package.nix

diff --git a/pkgs/by-name/ya/yadmMinimal/package.nix b/pkgs/by-name/ya/yadmMinimal/package.nix
new file mode 100644
index 000000000000..7554c12469d1
--- /dev/null
+++ b/pkgs/by-name/ya/yadmMinimal/package.nix
@@ -0,0 +1,10 @@
+{
+  yadm,
+}:
+yadm.override {
+  withAwk = false;
+  withEsh = false;
+  withJ2 = false;
+  withGpg = false;
+  withOpenssl = false;
+}
