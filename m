From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] teams/redis: init
Date: Mon, 08 Jun 2026 17:49:06 +0000
Message-ID: <529607.patch.6c78180e5a1e@nixpkgs.nixlore.dev>
In-Reply-To: <529607@nixpkgs.nixlore.dev>
References: <529607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529607/commits/6c78180e5a1e04500353ad7b7715035f48df2e84
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 43dda493bac4..cdd4d5518788 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -689,6 +689,10 @@ with lib.maintainers;
     github = "radicle";
   };
 
+  redis = {
+    github = "redis";
+  };
+
   rocm = {
     github = "rocm";
   };
