From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/keycloak: drop rejected option from docs example
Date: Wed, 18 Mar 2026 20:54:49 +0000
Message-ID: <501144.patch.4e5f69ad9a9a@nixpkgs.nixlore.dev>
In-Reply-To: <501144@nixpkgs.nixlore.dev>
References: <501144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501144/commits/4e5f69ad9a9a2fb75d380e2994f55430b6a67d23
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The example set `hostname-strict-backchannel`, which was removed from Keycloak and is rejected by the module, so it failed to evaluate.

Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/modules/services/web-apps/keycloak.md | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/keycloak.md b/nixos/modules/services/web-apps/keycloak.md
index b22b5a8cd282..7f517858cba9 100644
--- a/nixos/modules/services/web-apps/keycloak.md
+++ b/nixos/modules/services/web-apps/keycloak.md
@@ -154,7 +154,6 @@ A basic configuration with some custom settings could look like this:
     enable = true;
     settings = {
       hostname = "keycloak.example.com";
-      hostname-strict-backchannel = true;
     };
     initialAdminPassword = "e6Wcm0RrtegMEHl"; # change on first login
     sslCertificate = "/run/keys/ssl_cert";
