From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman: enable structuredAttrs
Date: Tue, 03 Nov 2026 23:17:05 +0000
Message-ID: <582878.patch.32ab394cc360@nixpkgs.nixlore.dev>
In-Reply-To: <582878@nixpkgs.nixlore.dev>
References: <582878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582878/commits/32ab394cc360e7ad11be852ef8c6f19e653c6d95
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podman/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 8cf9df059f3e..5415ca663399 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -46,6 +46,8 @@ buildGoModule (finalAttrs: {
   pname = "podman";
   version = "6.1.4";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "podman-container-tools";
     repo = "podman";
