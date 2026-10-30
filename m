From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skopeo: enable structuredAttrs
Date: Fri, 30 Oct 2026 00:00:27 +0000
Message-ID: <580733.patch.9530d977d4d8@nixpkgs.nixlore.dev>
In-Reply-To: <580733@nixpkgs.nixlore.dev>
References: <580733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580733/commits/9530d977d4d864130591e95e94243f0f3ef14825
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skopeo/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sk/skopeo/package.nix b/pkgs/by-name/sk/skopeo/package.nix
index 553d396023eb..5758cd8d54db 100644
--- a/pkgs/by-name/sk/skopeo/package.nix
+++ b/pkgs/by-name/sk/skopeo/package.nix
@@ -21,6 +21,8 @@ buildGoModule rec {
   pname = "skopeo";
   version = "1.24.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     rev = "v${version}";
     owner = "podman-container-tools";
