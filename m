From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] minimal-bootstrap team: add aleksi and pyrox0
Date: Tue, 09 Dec 2025 13:53:20 +0000
Message-ID: <469294.patch.cabcb61fb0bb@nixpkgs.nixlore.dev>
In-Reply-To: <469294@nixpkgs.nixlore.dev>
References: <469294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469294/commits/cabcb61fb0bbb2eaaa1ef155e1988cc27654d5ec
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding myself, and also pyrox0 per request at #stdenv:nixos.org
---
 maintainers/team-list.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index d7bd0f8d3e0b..6d09fe0932b7 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -662,10 +662,12 @@ with lib.maintainers;
   minimal-bootstrap = {
     members = [
       alejandrosame
+      aleksi
       artturin
       emilytrau
       ericson2314
       jk
+      pyrox0
       siraben
     ];
     scope = "Maintain the minimal-bootstrap toolchain and related packages.";
