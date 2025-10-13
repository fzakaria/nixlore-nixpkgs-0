From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] docker-tini: unset patches of original tini package
Date: Mon, 13 Oct 2025 11:11:23 +0000
Message-ID: <451640.patch.12828f1fa027@nixpkgs.nixlore.dev>
In-Reply-To: <451640@nixpkgs.nixlore.dev>
References: <451640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451640/commits/12828f1fa027d9b09bbec49b3a553263514c9aed
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 26754231051b..1a6924d470d4 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -123,6 +123,8 @@ let
           hash = tiniHash;
         };
 
+        patches = [ ];
+
         # Do not remove static from make files as we want a static binary
         postPatch = "";
 
