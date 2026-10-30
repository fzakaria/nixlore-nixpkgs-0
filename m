From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oci-seccomp-bpf-hook: enable structuredAttrs
Date: Fri, 30 Oct 2026 01:40:57 +0000
Message-ID: <580771.patch.2a965f73502b@nixpkgs.nixlore.dev>
In-Reply-To: <580771@nixpkgs.nixlore.dev>
References: <580771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580771/commits/2a965f73502bc0bff16506c79cf07aa61b8861af
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oci-seccomp-bpf-hook/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/oc/oci-seccomp-bpf-hook/package.nix b/pkgs/by-name/oc/oci-seccomp-bpf-hook/package.nix
index 8fec18ab6576..f633161a6bfd 100644
--- a/pkgs/by-name/oc/oci-seccomp-bpf-hook/package.nix
+++ b/pkgs/by-name/oc/oci-seccomp-bpf-hook/package.nix
@@ -12,6 +12,9 @@
 buildGoModule (finalAttrs: {
   pname = "oci-seccomp-bpf-hook";
   version = "1.3.0";
+
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "containers";
     repo = "oci-seccomp-bpf-hook";
