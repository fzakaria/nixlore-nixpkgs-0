From: "Pim Snel" <post@pimsnel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] improve option documentation
Date: Mon, 03 Nov 2025 19:57:06 +0000
Message-ID: <458221.patch.d561a4971c49@nixpkgs.nixlore.dev>
In-Reply-To: <458221@nixpkgs.nixlore.dev>
References: <458221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458221/commits/d561a4971c49651f9e75d603bcfef9b492d93e21
X-GitHub-Login: mipmip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/services/web-apps/documenso.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/documenso.nix b/nixos/modules/services/web-apps/documenso.nix
index 68e2f7c24327..7f9dd2b71876 100644
--- a/nixos/modules/services/web-apps/documenso.nix
+++ b/nixos/modules/services/web-apps/documenso.nix
@@ -48,9 +48,12 @@ in
           "postgres://documenso@localhost/documenso?host=/run/postgresql";
         '';
         description = ''
-          Database url. Note that any secret here would be world-readable. Use
-          `services.documenso.environmentFile` instead to include database
-          secrets.
+          Database url.
+          
+          :::{.note}
+          Any secret here would be world-readable.
+          Use `services.documenso.environmentFile` instead to include database secrets.
+          :::
         '';
       };
 
