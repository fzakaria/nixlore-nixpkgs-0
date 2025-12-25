From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faust: add faust2sndfile
Date: Thu, 25 Dec 2025 22:55:14 +0000
Message-ID: <474209.patch.dcfbe256f28c@nixpkgs.nixlore.dev>
In-Reply-To: <474209@nixpkgs.nixlore.dev>
References: <474209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474209/commits/dcfbe256f28c15f91160d2f534343bdafd681b91
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faust2sndfile/package.nix | 26 +++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/fa/faust2sndfile/package.nix

diff --git a/pkgs/by-name/fa/faust2sndfile/package.nix b/pkgs/by-name/fa/faust2sndfile/package.nix
new file mode 100644
index 000000000000..f834b0c2b807
--- /dev/null
+++ b/pkgs/by-name/fa/faust2sndfile/package.nix
@@ -0,0 +1,26 @@
+{
+  faust,
+  flac,
+  lame,
+  libmpg123,
+  libogg,
+  libopus,
+  libsndfile,
+  libvorbis,
+}:
+
+faust.wrapWithBuildEnv {
+
+  baseName = "faust2sndfile";
+
+  propagatedBuildInputs = [
+    flac
+    lame
+    libmpg123
+    libogg
+    libopus
+    libsndfile
+    libvorbis
+  ];
+
+}
