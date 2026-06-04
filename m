From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-render-docs: add viewport meta tag to manual
Date: Thu, 04 Jun 2026 14:30:56 +0000
Message-ID: <527989.patch.715ec4ddc869@nixpkgs.nixlore.dev>
In-Reply-To: <527989@nixpkgs.nixlore.dev>
References: <527989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527989/commits/715ec4ddc86981f22af28c383feed4bdf02958bf
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:opus-4.8
---
 .../by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index 7dbb78e07588..5b3c30ee1da4 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -372,6 +372,7 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
             '<html xmlns="http://www.w3.org/1999/xhtml">',
             ' <head>',
             '  <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />',
+            '  <meta name="viewport" content="width=device-width, initial-scale=1" />',
             f' <title>{toc.target.title}</title>',
             "".join((f'<link rel="stylesheet" type="text/css" href="{html.escape(style, True)}" />'
                      for style in self._html_params.stylesheets)),
