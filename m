From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] doc/readme: Clarify variable literals
Date: Sun, 27 Sep 2026 09:46:56 +0000
Message-ID: <567409.patch.851bc1b6dbd5@nixpkgs.nixlore.dev>
In-Reply-To: <567409@nixpkgs.nixlore.dev>
References: <567409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567409/commits/851bc1b6dbd5e683712d573121538b233048d759
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/README.md b/doc/README.md
index 14de0dd2651b..287e0a0bf60f 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -133,7 +133,7 @@ A few markups for other kinds of literals are also available:
 - `` {env}`XDG_DATA_DIRS` ``
 - `` {file}`/etc/passwd` ``
 - `` {option}`networking.useDHCP` ``
-- `` {var}`/etc/passwd` ``
+- `` {var}`pkgs` ``
 
 These literal kinds are used mostly in NixOS option documentation.
 
