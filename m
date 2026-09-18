From: "DanConwayDev" <DanConwayDev@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] maintainers: add danconwaydev
Date: Fri, 18 Sep 2026 15:07:43 +0000
Message-ID: <564621.patch.c3f330ef7169@nixpkgs.nixlore.dev>
In-Reply-To: <564621@nixpkgs.nixlore.dev>
References: <564621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564621/commits/c3f330ef7169cd09201dea1718f55e6d65fe02ea
X-GitHub-Login: DanConwayDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Register DanConwayDev as the maintainer of the ngit client and ngit-grasp
server additions. Keep the maintainer identity separate so both package
commits can resolve their maintainer entry independently.

Use the confirmed GitHub account ID and supplied contact address. No PGP
fingerprint or signing-key claim is made.

Validation: evaluated lib.maintainers.danconwaydev and checked the entry's
ordering and formatting.

Assisted-by: Codex (GPT-5)
Assisted-by: Codex (GPT-6)
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8495bc41199a..aa47c5222d08 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6333,6 +6333,12 @@
     githubId = 245394;
     name = "Hannu Hartikainen";
   };
+  danconwaydev = {
+    email = "DanConwayDev@protonmail.com";
+    github = "DanConwayDev";
+    githubId = 114834599;
+    name = "DanConwayDev";
+  };
   dandedotdev = {
     email = "contact@dande.dev";
     github = "dandedotdev";
