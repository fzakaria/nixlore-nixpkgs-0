From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stack: update patches for semaphore-compat >= 2.0
Date: Thu, 22 Oct 2026 19:29:31 +0000
Message-ID: <577504.patch.827fc1b3c7db@nixpkgs.nixlore.dev>
In-Reply-To: <577504@nixpkgs.nixlore.dev>
References: <577504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577504/commits/827fc1b3c7db48feb3428ef6977cf5067010d702
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/commercialhaskell/stack/pull/6935 was updated after
we fetched its patches.  This commit updates those patches.
---
 .../haskell-modules/configuration-common.nix         | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index a401088ede26..54cce44d1f89 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -179,19 +179,19 @@ with haskellLib;
         # c.f. https://github.com/commercialhaskell/stack/issues/693
         (pkgs.fetchpatch {
           name = "stack-semaphore-compat-2.0.patch";
-          url = "https://github.com/commercialhaskell/stack/commit/c9e3cbc3f460de65d5abeffb583242255b41be23.patch";
+          url = "https://github.com/commercialhaskell/stack/commit/31d28c450aac4daf26f748bf2db07237ab726d2d.patch";
           includes = [ "src/**" ];
-          hash = "sha256-flf1f/QoBZAw9VRTzdNJQu+Zt1b+9q/pi7+1ukCad6c=";
+          hash = "sha256-dr9HxAoc024nAHx+AbvCc0AsQlRemsto6e0q5vsQ0Yw=";
         })
         (pkgs.fetchpatch {
           name = "stack-semaphore-compat-compiler-paths.patch";
-          url = "https://github.com/commercialhaskell/stack/commit/02fa193245fc7210c6ce88646b2fa94ab39b9fc4.patch";
-          hash = "sha256-oE0GfXADSYlPceurzeZbq1Ix14gOtZEBssA8ZINv2qs=";
+          url = "https://github.com/commercialhaskell/stack/commit/26bbb59e8a6f81ba0c460c4f0a3b91be03fbbede.patch";
+          hash = "sha256-PFHnPhq3btHJv2TNmlNQDD8JhQB5jrV52fGi01CEepc=";
         })
         (pkgs.fetchpatch {
           name = "stack-semaphore-ghc-compat-map.patch";
-          url = "https://github.com/commercialhaskell/stack/commit/960e704b9cd61094b75fad4689f0034b4435a268.patch";
-          hash = "sha256-zYIsttG3z4gbpfXgQsKz0PlkAEzODlLYiYdPpfBohvM=";
+          url = "https://github.com/commercialhaskell/stack/commit/106614b898367e551f06bd434c64bb0c0eaea3fa.patch";
+          hash = "sha256-QnstDRRNJ4mUPOJdB3YWAM9bssIvJcJZtfMVIPOUU5M=";
         })
       ]
       (
