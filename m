From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] prisma-engines_7: remove `PRISMA_FMT_BINARY` env var from `setup-hook.sh`
Date: Thu, 19 Feb 2026 14:31:48 +0000
Message-ID: <492116.patch.c374687bbffe@nixpkgs.nixlore.dev>
In-Reply-To: <492116@nixpkgs.nixlore.dev>
References: <492116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492116/commits/c374687bbffe360dec6477b0ce4a098d054cdcaf
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 91ad6aff95484cffede2dd90b7f2a02e0099e05f)
---
 pkgs/by-name/pr/prisma-engines_7/setup-hook.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pr/prisma-engines_7/setup-hook.sh b/pkgs/by-name/pr/prisma-engines_7/setup-hook.sh
index 719845167aed..6d99b80ab45b 100644
--- a/pkgs/by-name/pr/prisma-engines_7/setup-hook.sh
+++ b/pkgs/by-name/pr/prisma-engines_7/setup-hook.sh
@@ -1,2 +1 @@
 export PRISMA_SCHEMA_ENGINE_BINARY="@out@/bin/schema-engine"
-export PRISMA_FMT_BINARY="@out@/bin/prisma-fmt"
