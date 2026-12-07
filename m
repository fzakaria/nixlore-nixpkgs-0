From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] doc/release-notes: mentions the changes in the release notes
Date: Mon, 07 Dec 2026 12:51:07 +0000
Message-ID: <598753.patch.cee414e7c745@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/cee414e7c74567238b5132ab33dafbac38b6c408
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 1398cd082f29..e89f7ad2e13c 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -78,4 +78,4 @@
 
 ### Additions and Improvements {#sec-nixpkgs-release-27.05-lib-additions-improvements}
 
-- Create the first release note entry in this section!
+- tmpfile generatioon backend can now be changed through the option `boot.tmpfiles.<name>.enable`. `systemd` and `seedfiles` are included options.
