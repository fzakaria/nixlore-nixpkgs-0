From: "Lisa Scheers" <lisa@scheers.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/freenet-core: adapt to Hyphanet rename
Date: Sun, 26 Jul 2026 01:14:27 +0000
Message-ID: <545814.patch.6b486acbd901@nixpkgs.nixlore.dev>
In-Reply-To: <545814@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814/commits/6b486acbd9016828932e69e56c99988d6c55b6dd
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep the module list aligned with master and refer to the renamed Hyphanet service in the release notes.

Assisted-by: OpenAI Codex (GPT-6)
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 +-
 nixos/modules/module-list.nix                     | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 2426392dea33..f1c70e237ad9 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -36,7 +36,7 @@
   called Locutus, is now available as
   [services.freenet-core](#opt-services.freenet-core.enable). It is not
   compatible with [Hyphanet](https://www.hyphanet.org/), the Java project
-  formerly named Freenet, which remains available as `services.freenet`.
+  formerly named Freenet, which remains available as `services.hyphanet`.
 
 - [tranquil](https://tangled.org/tranquil.farm/tranquil-pds) is an ATProto PDS (personal data server) implementation in Rust. A featureful, spec conscious and community driven alternative to the Bluesky reference implementation PDS. Available as [services.tranquil-pds](#opt-services.tranquil-pds.enable).
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 64ff9f5b77d1..beadafc401e1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1246,7 +1246,6 @@
   ./services/networking/firezone/server.nix
   ./services/networking/flannel.nix
   ./services/networking/freenet-core.nix
-  ./services/networking/freenet.nix
   ./services/networking/freeradius.nix
   ./services/networking/frp.nix
   ./services/networking/frr.nix
