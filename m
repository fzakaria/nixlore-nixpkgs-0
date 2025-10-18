From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] nixos/sshguard: add h7x4 as maintainer
Date: Sat, 18 Oct 2025 17:39:56 +0000
Message-ID: <453278.patch.6b1b0827113b@nixpkgs.nixlore.dev>
In-Reply-To: <453278@nixpkgs.nixlore.dev>
References: <453278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453278/commits/6b1b0827113b8c21362c9c799fd800abf23d245b
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/sshguard.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/security/sshguard.nix b/nixos/modules/services/security/sshguard.nix
index 850adc0b1ec1..1e02c64a3f97 100644
--- a/nixos/modules/services/security/sshguard.nix
+++ b/nixos/modules/services/security/sshguard.nix
@@ -8,6 +8,8 @@ let
   cfg = config.services.sshguard;
 in
 {
+  meta.maintainers = with lib.maintainers; [ h7x4 ];
+
   options = {
     services.sshguard = {
       enable = lib.mkOption {
