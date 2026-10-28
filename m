From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runc: enable structuredAttrs
Date: Wed, 28 Oct 2026 17:05:04 +0000
Message-ID: <580133.patch.7bfedb6f4648@nixpkgs.nixlore.dev>
In-Reply-To: <580133@nixpkgs.nixlore.dev>
References: <580133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580133/commits/7bfedb6f4648be586e103615b708139cfba468fe
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ru/runc/package.nix b/pkgs/by-name/ru/runc/package.nix
index f1c05d3b0d6c..1ef7bc254d55 100644
--- a/pkgs/by-name/ru/runc/package.nix
+++ b/pkgs/by-name/ru/runc/package.nix
@@ -18,6 +18,8 @@ buildGoModule (finalAttrs: {
   pname = "runc";
   version = "1.5.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "opencontainers";
     repo = "runc";
