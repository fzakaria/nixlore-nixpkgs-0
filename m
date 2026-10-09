From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainer-list: Update maintainer list for @shymega
Date: Fri, 09 Oct 2026 21:45:18 +0000
Message-ID: <572260.patch.2094781f5ea0@nixpkgs.nixlore.dev>
In-Reply-To: <572260@nixpkgs.nixlore.dev>
References: <572260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572260/commits/2094781f5ea03ad9ab2d5d15aead90b74952a7ce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add email, matrix ID, and GPG keys.

Assisted-by: Claude <noreply@anthropic.com>
(cherry picked from commit 2a0e6aa44020b3d1e0a0423271b19a8901db57a6)
---
 maintainers/maintainer-list.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5dc70d01da7b..5ec40c1eb15b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25507,6 +25507,9 @@
     name = "Dom Rodriguez";
     github = "shymega";
     githubId = 1334592;
+    email = "shymega@shymega.org.uk";
+    matrix = "@dom:rodriguez.org.uk";
+    keys = [ { fingerprint = "EB0D 45E6 D0DC 1BA1 A2B5  FC24 72DC F123 1E54 BD43"; } ];
   };
   siddarthkay = {
     email = "siddarthkay@gmail.com";
