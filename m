From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libseccomp: enable structuredAttrs
Date: Tue, 24 Nov 2026 12:23:19 +0000
Message-ID: <592547.patch.39294eb8344d@nixpkgs.nixlore.dev>
In-Reply-To: <592547@nixpkgs.nixlore.dev>
References: <592547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592547/commits/39294eb8344d3cee4d6995d5b8c1f73e7c3907c5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libseccomp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libseccomp/package.nix b/pkgs/by-name/li/libseccomp/package.nix
index 5e223f38778a..f6a2ee7a34d2 100644
--- a/pkgs/by-name/li/libseccomp/package.nix
+++ b/pkgs/by-name/li/libseccomp/package.nix
@@ -59,6 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "High level library for the Linux Kernel seccomp filter";
     mainProgram = "scmp_sys_resolver";
