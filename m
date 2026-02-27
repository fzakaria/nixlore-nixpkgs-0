From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] emacsPackages.futur: 1.0 -> 1.1
Date: Fri, 27 Feb 2026 03:04:07 +0000
Message-ID: <494565.patch.aeae3dc4b8c2@nixpkgs.nixlore.dev>
In-Reply-To: <494565@nixpkgs.nixlore.dev>
References: <494565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494565/commits/aeae3dc4b8c22a51a6149df506a4239e4a406259
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.0 fails to build due to elisp error on Emacs 30.2.
---
 .../editors/emacs/elisp-packages/elpa-generated.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
index be5225225f79..839a0823bd23 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix
@@ -3788,10 +3788,10 @@
     elpaBuild {
       pname = "futur";
       ename = "futur";
-      version = "1.0";
+      version = "1.1";
       src = fetchurl {
-        url = "https://elpa.gnu.org/packages/futur-1.0.tar";
-        sha256 = "1pi7r87lddhf6fnvj78had1s9rpzfddcsw0ws8gc6czwly3n8vxg";
+        url = "https://elpa.gnu.org/packages/futur-1.1.tar";
+        sha256 = "1q72dd6hnq3d5si9jr15nhqf5j6zk2k3c6dd3xv3k80cbfvwj9rx";
       };
       packageRequires = [ ];
       meta = {
