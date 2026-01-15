From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ersatztv: remove dependency on Microsoft.AspNetCore.App.Internal.Assets
Date: Thu, 15 Jan 2026 19:20:57 +0000
Message-ID: <480456.patch.67d167a0e989@nixpkgs.nixlore.dev>
In-Reply-To: <480456@nixpkgs.nixlore.dev>
References: <480456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480456/commits/67d167a0e98951792e9d1b1dab3568e767e1bb15
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/ersatztv/nuget-deps.json | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/er/ersatztv/nuget-deps.json b/pkgs/by-name/er/ersatztv/nuget-deps.json
index 84491619138b..e4c862ee5b5f 100644
--- a/pkgs/by-name/er/ersatztv/nuget-deps.json
+++ b/pkgs/by-name/er/ersatztv/nuget-deps.json
@@ -309,11 +309,6 @@
     "version": "5.0.0",
     "hash": "sha256-THQ8Z7DAoMDEqAS7feAmAt82NvU7H90Y+jYwC7NwL+0="
   },
-  {
-    "pname": "Microsoft.AspNetCore.App.Internal.Assets",
-    "version": "10.0.2",
-    "hash": "sha256-nh+JRXHTI01RUDFeEw4yep4iMxci5R7zKyRX2Tkd/mc="
-  },
   {
     "pname": "Microsoft.AspNetCore.Authentication.JwtBearer",
     "version": "10.0.1",
