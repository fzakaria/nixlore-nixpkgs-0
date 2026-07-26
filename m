From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs.pkgs.org: update src hash
Date: Sun, 26 Jul 2026 14:13:34 +0000
Message-ID: <545964.patch.7492b063a3b4@nixpkgs.nixlore.dev>
In-Reply-To: <545964@nixpkgs.nixlore.dev>
References: <545964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545964/commits/7492b063a3b4e7b0184f9784a9751a38bea3ed77
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tarball metadata and content about date are changed.

See https://github.com/NixOS/nixpkgs/issues/545949

Fixes: #545949
---
 .../editors/emacs/elisp-packages/elpa-generated.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
index 95b2b716ab6d..59ed7d50f97e 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
@@ -6648,7 +6648,7 @@
       version = "9.8.7";
       src = fetchurl {
         url = "https://elpa.gnu.org/packages/org-9.8.7.tar";
-        sha256 = "1y7sf3p9jqkfw8k6wddy2p9hfskiq4a5hkx8sq39dgb4sri6v03d";
+        sha256 = "1pxljdl67f3lajsafrwb46dc4wgy3kd6x3g4n2hkdab915xkqlnr";
       };
       packageRequires = [ ];
       meta = {
