From: "Cassie" <37855219+CodeF53@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: add content-visibility: auto
Date: Wed, 18 Mar 2026 08:21:59 +0000
Message-ID: <500960.patch.c90739d2c676@nixpkgs.nixlore.dev>
In-Reply-To: <500960@nixpkgs.nixlore.dev>
References: <500960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500960/commits/c90739d2c676aebda0ee810420a7cd32728c8c4b
X-GitHub-Login: CodeF53
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adding `content-visibility: auto` to `.chapter` improves rendering
performance by skipping the rendering of off-screen content of the
manual.
---
 doc/style.css | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/doc/style.css b/doc/style.css
index a4bb35d923b4..7549ee2e1145 100644
--- a/doc/style.css
+++ b/doc/style.css
@@ -490,3 +490,7 @@ div.appendix .variablelist .term {
   font-family: Roboto;
   src: url(Roboto.ttf);
 }
+
+.chapter {
+  content-visibility: auto;
+}
