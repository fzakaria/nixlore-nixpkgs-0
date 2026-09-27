From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] doc/readme: Explain how literals are formatted
Date: Sun, 27 Sep 2026 09:46:57 +0000
Message-ID: <567409.patch.29fb5377de97@nixpkgs.nixlore.dev>
In-Reply-To: <567409@nixpkgs.nixlore.dev>
References: <567409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567409/commits/29fb5377de973dae5beca1e5ed2927e48335eac5
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/README.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/README.md b/doc/README.md
index 287e0a0bf60f..cc83c9e2012f 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -135,6 +135,8 @@ A few markups for other kinds of literals are also available:
 - `` {option}`networking.useDHCP` ``
 - `` {var}`pkgs` ``
 
+The values will be formatted as inline `<code>` elements.
+
 These literal kinds are used mostly in NixOS option documentation.
 
 This syntax is taken from [MyST](https://myst-parser.readthedocs.io/en/latest/syntax/syntax.html#roles-an-in-line-extension-point).
