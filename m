From: "Taeer Bar-Yam" <taeer@bar-yam.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nominatim: add nominatim-api to PYTHONPATH
Date: Mon, 30 Mar 2026 20:57:43 +0000
Message-ID: <505102.patch.e1aaee8a535e@nixpkgs.nixlore.dev>
In-Reply-To: <505102@nixpkgs.nixlore.dev>
References: <505102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505102/commits/e1aaee8a535e8c7878507aaa65cd9241f9611e26
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/nominatim.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/search/nominatim.nix b/nixos/modules/services/search/nominatim.nix
index 39cf047a98a9..419b09ed5e70 100644
--- a/nixos/modules/services/search/nominatim.nix
+++ b/nixos/modules/services/search/nominatim.nix
@@ -257,6 +257,7 @@ in
               cfg.package
               falcon
               uvicorn
+              nominatim-api
             ];
           NOMINATIM_DATABASE_DSN = nominatimApiDsn;
           NOMINATIM_DATABASE_WEBUSER = cfg.database.apiUser;
