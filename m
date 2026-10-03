From: "lylythechosenone" <code@lysandermealy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xcode-build-server: make nixpkgs-vet happy
Date: Sat, 03 Oct 2026 18:31:24 +0000
Message-ID: <569921.patch.ff4cd1cd6754@nixpkgs.nixlore.dev>
In-Reply-To: <569921@nixpkgs.nixlore.dev>
References: <569921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569921/commits/ff4cd1cd6754d16a6da3d889adcc79be9850e62b
X-GitHub-Login: lylythechosenone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcode-build-server/package.nix | 3 +++
 result                                         | 1 +
 2 files changed, 4 insertions(+)
 create mode 120000 result

diff --git a/pkgs/by-name/xc/xcode-build-server/package.nix b/pkgs/by-name/xc/xcode-build-server/package.nix
index d5d9c4aee030..695a10899ed5 100644
--- a/pkgs/by-name/xc/xcode-build-server/package.nix
+++ b/pkgs/by-name/xc/xcode-build-server/package.nix
@@ -10,6 +10,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "xcode-build-server";
   version = "1.3.0";
 
+  strictDeps = true;
+  __structuredattrs = true;
+
   src = fetchFromGitHub {
     owner = "SolaWing";
     repo = "xcode-build-server";
diff --git a/result b/result
new file mode 120000
index 000000000000..c356b19b5b48
--- /dev/null
+++ b/result
@@ -0,0 +1 @@
+/nix/store/j690amrk7g4zzffrqckd7dpxd9zjpsh3-xcode-build-server-1.3.0
\ No newline at end of file
