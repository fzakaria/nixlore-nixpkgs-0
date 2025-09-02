From: "Picnoir" <picnoir@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/pleroma: rm x-xss-protection
Date: Tue, 02 Sep 2025 08:38:51 +0000
Message-ID: <439464.patch.f2edbb6a1674@nixpkgs.nixlore.dev>
In-Reply-To: <439464@nixpkgs.nixlore.dev>
References: <439464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439464/commits/f2edbb6a16749b45f82bc47ead9eb98bb4b1b81a
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/438800
---
 nixos/tests/pleroma.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/pleroma.nix b/nixos/tests/pleroma.nix
index dec5840bec3c..793a034b3c66 100644
--- a/nixos/tests/pleroma.nix
+++ b/nixos/tests/pleroma.nix
@@ -244,7 +244,6 @@ import ./make-test-python.nix (
                     if ($request_method = OPTIONS) {
                         return 204;
                     }
-                    add_header X-XSS-Protection "1; mode=block";
                     add_header X-Permitted-Cross-Domain-Policies none;
                     add_header X-Frame-Options DENY;
                     add_header X-Content-Type-Options nosniff;
