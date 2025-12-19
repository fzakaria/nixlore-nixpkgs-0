From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] prisma-engines_7: remove `PRISMA_FMT_BINARY` env var from `setup-hook.sh`
Date: Fri, 19 Dec 2025 13:19:32 +0000
Message-ID: <472380.patch.91ad6aff9548@nixpkgs.nixlore.dev>
In-Reply-To: <472380@nixpkgs.nixlore.dev>
References: <472380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472380/commits/91ad6aff95484cffede2dd90b7f2a02e0099e05f
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
