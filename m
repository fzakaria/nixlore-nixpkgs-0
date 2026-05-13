From: "Mutasem-mk4" <140179052+Mutasem-mk4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/doc/release-notes: announce security.artifacts
Date: Wed, 13 May 2026 02:20:54 +0000
Message-ID: <519619.patch.865b3d5c2fe2@nixpkgs.nixlore.dev>
In-Reply-To: <519619@nixpkgs.nixlore.dev>
References: <519619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519619/commits/865b3d5c2fe26c7ecfd1fe47397290b934ac052b
X-GitHub-Login: Mutasem-mk4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index c017279d73b5..aa33e034f34b 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -4,12 +4,16 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- **`security.artifacts` introduced:** A new backend-agnostic abstraction for secret management. It decouples NixOS services from specific secret backends (such as `sops-nix` or `agenix`), allowing you to inject secrets into any supported service generically.
+
 - Create the first release note entry in this section!
 
 ## New Modules {#sec-release-26.11-new-modules}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `security.artifacts`, a generic abstraction layer for secrets with built-in providers for `sops-nix`, `agenix`, `systemd-creds`, and a `dummy` CI provisioner.
+
 - Create the first release note entry in this section!
 
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
