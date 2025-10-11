From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 89/90] nixos/mopidy: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:52 +0000
Message-ID: <450933.patch.dd3d166ef88c@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/dd3d166ef88c84e97e0a34fbfd9161be1e441b72
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/mopidy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/mopidy.nix b/nixos/modules/services/audio/mopidy.nix
index 1ec1950a0970..e53a237828a8 100644
--- a/nixos/modules/services/audio/mopidy.nix
+++ b/nixos/modules/services/audio/mopidy.nix
@@ -38,7 +38,7 @@ in
 
       dataDir = lib.mkOption {
         default = "/var/lib/mopidy";
-        type = lib.types.str;
+        type = lib.types.path;
         description = ''
           The directory where Mopidy stores its state.
         '';
