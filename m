From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-buildx: enable structuredAttrs
Date: Wed, 28 Oct 2026 18:42:28 +0000
Message-ID: <580188.patch.4f4cf21b7ab6@nixpkgs.nixlore.dev>
In-Reply-To: <580188@nixpkgs.nixlore.dev>
References: <580188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580188/commits/4f4cf21b7ab63d27d59d54df4865aaccacced4b7
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-buildx/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/do/docker-buildx/package.nix b/pkgs/by-name/do/docker-buildx/package.nix
index 10ec200adc03..86d0696ac100 100644
--- a/pkgs/by-name/do/docker-buildx/package.nix
+++ b/pkgs/by-name/do/docker-buildx/package.nix
@@ -8,6 +8,8 @@ buildGoModule rec {
   pname = "docker-buildx";
   version = "0.35.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "docker";
     repo = "buildx";
