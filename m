From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] orc: enable strictDeps
Date: Fri, 04 Dec 2026 14:31:57 +0000
Message-ID: <597517.patch.5fef40e1877e@nixpkgs.nixlore.dev>
In-Reply-To: <597517@nixpkgs.nixlore.dev>
References: <597517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597517/commits/5fef40e1877e008f5edcf190d9167cc1e3a9508c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/or/orc/package.nix b/pkgs/by-name/or/orc/package.nix
index 9cd3a3cabdf3..51dd2b6b05c7 100644
--- a/pkgs/by-name/or/orc/package.nix
+++ b/pkgs/by-name/or/orc/package.nix
@@ -59,6 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
     mesonEmulatorHook
   ];
 
+  strictDeps = true;
+
   # https://gitlab.freedesktop.org/gstreamer/orc/-/issues/41
   doCheck =
     !(
