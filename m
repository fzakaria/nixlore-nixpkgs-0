From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/OWNERS: add golang team to Go compiler packages
Date: Mon, 26 Oct 2026 20:12:43 +0000
Message-ID: <579375.patch.9fae0b35878a@nixpkgs.nixlore.dev>
In-Reply-To: <579375@nixpkgs.nixlore.dev>
References: <579375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579375/commits/9fae0b35878a434af147b90575a46863ab600124
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 332d914e008f..481f11a1b709 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -395,9 +395,9 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /doc/build-helpers/images/dockertools.section.md @roberth @jhol @NixOS/documentation-team
 
 # Go
-/doc/languages-frameworks/go.section.md @kalbasit @Mic92 @NixOS/documentation-team
-/pkgs/build-support/go @kalbasit @Mic92
-/pkgs/development/compilers/go @kalbasit @Mic92
+/doc/languages-frameworks/go.section.md @NixOS/golang @NixOS/documentation-team
+/pkgs/build-support/go @NixOS/golang
+/pkgs/development/compilers/go @NixOS/golang
 
 # GNOME
 /pkgs/desktops/gnome                              @NixOS/gnome
