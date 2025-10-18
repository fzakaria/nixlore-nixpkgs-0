From: "KunyaKud" <KunyaKud@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hydrus: Add KunyaKud to maintainers
Date: Sat, 18 Oct 2025 20:50:20 +0000
Message-ID: <453324.patch.ff912ec706fa@nixpkgs.nixlore.dev>
In-Reply-To: <453324@nixpkgs.nixlore.dev>
References: <453324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453324/commits/ff912ec706fa6b28f40002779bd6bc7e0a977676
X-GitHub-Login: KunyaKud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydrus/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hy/hydrus/package.nix b/pkgs/by-name/hy/hydrus/package.nix
index 3abc5107eef3..f21086180b49 100644
--- a/pkgs/by-name/hy/hydrus/package.nix
+++ b/pkgs/by-name/hy/hydrus/package.nix
@@ -165,6 +165,7 @@ python3Packages.buildPythonApplication rec {
     maintainers = with lib.maintainers; [
       dandellion
       evanjs
+      KunyaKud
     ];
   };
 }
