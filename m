From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devbox: enable structuredAttrs
Date: Wed, 09 Dec 2026 17:35:16 +0000
Message-ID: <599945.patch.bb08b66a6f6c@nixpkgs.nixlore.dev>
In-Reply-To: <599945@nixpkgs.nixlore.dev>
References: <599945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599945/commits/bb08b66a6f6c3dc79d3fa2921019491e947cb37e
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devbox/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/de/devbox/package.nix b/pkgs/by-name/de/devbox/package.nix
index 3b78ea9e98c9..fcdba8a032fd 100644
--- a/pkgs/by-name/de/devbox/package.nix
+++ b/pkgs/by-name/de/devbox/package.nix
@@ -38,6 +38,8 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/devbox completion zsh)
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Instant, easy, predictable shells and containers";
     homepage = "https://www.jetify.com/devbox";
