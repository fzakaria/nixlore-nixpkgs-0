From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] phpExtensions.parallel: 1.2.6 -> 1.2.15
Date: Tue, 17 Nov 2026 15:26:39 +0000
Message-ID: <589556.patch.7389c758309b@nixpkgs.nixlore.dev>
In-Reply-To: <589556@nixpkgs.nixlore.dev>
References: <589556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589556/commits/7389c758309b8015e8e70635c2ee294e9daf3321
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/parallel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/parallel/default.nix b/pkgs/development/php-packages/parallel/default.nix
index 8271d85884c3..83e2761453ac 100644
--- a/pkgs/development/php-packages/parallel/default.nix
+++ b/pkgs/development/php-packages/parallel/default.nix
@@ -6,8 +6,8 @@
 
 buildPecl {
   pname = "parallel";
-  version = "1.2.6";
-  hash = "sha256-tFQUbRxEb7gJlec0447akrngkJ0UZqojz5QNfXqvDcA=";
+  version = "1.2.15";
+  hash = "sha256-J8Syykv6Z+/r6EVBrE0lVHunW2AxOcjw4TZ4DQgPuSQ=";
   meta = {
     description = "Parallel concurrency API";
     # parallel extension requires PHP with ZTS enabled
