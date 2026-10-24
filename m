From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl5Packages.ForksSuper: enable strictDeps, enable structuredAttrs
Date: Sat, 24 Oct 2026 10:05:10 +0000
Message-ID: <578247.patch.edc45d07b255@nixpkgs.nixlore.dev>
In-Reply-To: <578247@nixpkgs.nixlore.dev>
References: <578247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578247/commits/edc45d07b2556b5631099114e885248764d6c78f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 8986e0b13b67..7d62b2b136cb 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -14686,6 +14686,8 @@ with self;
     };
     doCheck = false;
     propagatedBuildInputs = [ URI ];
+    strictDeps = true;
+    __structuredAttrs = true;
     meta = {
       description = "Extensions and convenience methods to manage background processes";
       license = with lib.licenses; [
