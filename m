From: "git@71rd.net" <git@71rd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.kanidm: fix broken link in description
Date: Wed, 29 Jul 2026 19:16:29 +0000
Message-ID: <547176.patch.71de89537dba@nixpkgs.nixlore.dev>
In-Reply-To: <547176@nixpkgs.nixlore.dev>
References: <547176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547176/commits/71de89537dba3b9f1b7b546a5144ba20e33fb33d
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/kanidm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 2905f5ef0d70..19c72cd87d10 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -325,7 +325,7 @@ in
               This can be left at `null`, only if your instance has the role `ReadOnlyReplica`.
               While it is possible to change the domain later on, it requires extra steps!
               Please consider the warnings and execute the steps described
-              [in the documentation](https://kanidm.github.io/kanidm/stable/administrivia.html#rename-the-domain).
+              [in the documentation](https://kanidm.github.io/kanidm/stable/domain_rename.html).
             '';
             example = "example.org";
             default = null;
