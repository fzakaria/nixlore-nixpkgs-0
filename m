From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydrus: remove broken dependency
Date: Sat, 14 Feb 2026 14:42:32 +0000
Message-ID: <490406.patch.7bf4335599a2@nixpkgs.nixlore.dev>
In-Reply-To: <490406@nixpkgs.nixlore.dev>
References: <490406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490406/commits/7bf4335599a2633041a19c2bf5339cf70cc80878
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydrus no longer requires this dependency.
---
 pkgs/by-name/hy/hydrus/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/hy/hydrus/package.nix b/pkgs/by-name/hy/hydrus/package.nix
index 1289707d6f2d..4870215dff1d 100644
--- a/pkgs/by-name/hy/hydrus/package.nix
+++ b/pkgs/by-name/hy/hydrus/package.nix
@@ -68,7 +68,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pillow
     pillow-heif
     psutil
-    psd-tools
     pympler
     pyopenssl
     pyqt6
