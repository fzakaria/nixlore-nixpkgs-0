From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ccache: add versionCheckHook
Date: Tue, 20 Oct 2026 00:56:23 +0000
Message-ID: <576177.patch.562fabd1c1c1@nixpkgs.nixlore.dev>
In-Reply-To: <576177@nixpkgs.nixlore.dev>
References: <576177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576177/commits/562fabd1c1c1c2f905bdb6adf4ccbea82f93e91c
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccache/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cc/ccache/package.nix b/pkgs/by-name/cc/ccache/package.nix
index f1d8af0626d3..b01ab23e3880 100644
--- a/pkgs/by-name/cc/ccache/package.nix
+++ b/pkgs/by-name/cc/ccache/package.nix
@@ -14,6 +14,7 @@
   bashInteractive,
   ctestCheckHook,
   elfutils,
+  versionCheckHook,
   writableTmpDirAsHomeHook,
   xcodebuild,
   doctest,
@@ -92,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     bashInteractive
     ctestCheckHook
     elfutils # eu-elfcmp
+    versionCheckHook
     writableTmpDirAsHomeHook
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin xcodebuild;
