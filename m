From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos/tests/nextcloud: fix typo
Date: Sun, 11 Oct 2026 21:33:36 +0000
Message-ID: <572974.patch.6c14d62ea911@nixpkgs.nixlore.dev>
In-Reply-To: <572974@nixpkgs.nixlore.dev>
References: <572974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572974/commits/6c14d62ea91188b52f84230c5f5192b9655fccd7
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nextcloud/with-objectstore.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/nextcloud/with-objectstore.nix b/nixos/tests/nextcloud/with-objectstore.nix
index e225b9c3bc5c..39235d4f1fc9 100644
--- a/nixos/tests/nextcloud/with-objectstore.nix
+++ b/nixos/tests/nextcloud/with-objectstore.nix
@@ -172,7 +172,7 @@ runTest (
             # Cannot assert an exact number here, nc27 writes more stuff initially into S3.
             # For now let's assume it's always the most recently added file.
             assert len(files) > 0, f"""
-              Expected to have at least one object in garage/nextcloud. But `mc ls` gave output:
+              Expected to have at least one object in garage/nextcloud. But `aws s3 ls` gave output:
 
               '{files}'
             """
