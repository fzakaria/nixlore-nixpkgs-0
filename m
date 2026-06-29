From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release: drop x86_64-darwin from supported systems
Date: Mon, 29 Jun 2026 14:16:25 +0000
Message-ID: <536674.patch.ea4debe74f5f@nixpkgs.nixlore.dev>
In-Reply-To: <536674@nixpkgs.nixlore.dev>
References: <536674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536674/commits/ea4debe74f5ff3c83e94470d3b84e1b8e13c6cba
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-supported-systems.json | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/release-supported-systems.json b/pkgs/top-level/release-supported-systems.json
index 44c18f1abf0e..c8dd96072651 100644
--- a/pkgs/top-level/release-supported-systems.json
+++ b/pkgs/top-level/release-supported-systems.json
@@ -2,5 +2,4 @@
   "aarch64-linux",
   "aarch64-darwin",
   "x86_64-linux",
-  "x86_64-darwin"
 ]
