From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] nixos/canaille: don't include ldap dependencies as the module uses PostgreSQL
Date: Sat, 31 Oct 2026 18:52:26 +0000
Message-ID: <581494.patch.b0a34614604d@nixpkgs.nixlore.dev>
In-Reply-To: <581494@nixpkgs.nixlore.dev>
References: <581494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581494/commits/b0a34614604d96271c84e75d376a41afa405c52e
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/canaille.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/security/canaille.nix b/nixos/modules/services/security/canaille.nix
index cddd794a86c3..88914a60f14f 100644
--- a/nixos/modules/services/security/canaille.nix
+++ b/nixos/modules/services/security/canaille.nix
@@ -43,7 +43,6 @@ let
             ++ old.optional-dependencies.front
             ++ old.optional-dependencies.oidc
             ++ old.optional-dependencies.scim
-            ++ old.optional-dependencies.ldap
             ++ old.optional-dependencies.sentry
             ++ old.optional-dependencies.postgresql
             ++ old.optional-dependencies.otp
