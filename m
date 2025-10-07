From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] aliases: add trillium-next-*
Date: Tue, 07 Oct 2025 16:54:24 +0000
Message-ID: <449567.patch.3514ae00c5d8@nixpkgs.nixlore.dev>
In-Reply-To: <449567@nixpkgs.nixlore.dev>
References: <449567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449567/commits/3514ae00c5d8c47f4cfe4b153ba305ccb8c06344
X-GitHub-Login: stuct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed in https://www.github.com/NixOS/nixpkgs/pull/434791

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
(cherry picked from commit ebdb272cd4fa2220d0765a4f7c0ee91d7d1a91d6)
---
 pkgs/top-level/aliases.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 56e9e552d870..29a44fd0b7a0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1936,6 +1936,8 @@ mapAliases {
   trfl = throw "trfl has been removed, because it has not received an update for 3 years and was broken"; # Added 2024-07-25
   trezor_agent = trezor-agent; # Added 2024-01-07
   openai-triton-llvm = triton-llvm; # added 2024-07-18
+  trilium-next-desktop = trilium-desktop; # Added 2025-08-30
+  trilium-next-server = trilium-server; # Added 2025-08-30
   trust-dns = hickory-dns; # Added 2024-08-07
   tumpa = throw "tumpa has been removed, as it is broken"; # Added 2024-07-15
   turbogit = throw "turbogit has been removed as it is unmaintained upstream and depends on an insecure version of libgit2"; # Added 2024-08-25
