From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.licenses: mark licenses.fraunhofer-fdk as patent-encumbered
Date: Thu, 19 Nov 2026 09:22:32 +0000
Message-ID: <590298.patch.68dbf9fc2517@nixpkgs.nixlore.dev>
In-Reply-To: <590298@nixpkgs.nixlore.dev>
References: <590298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590298/commits/68dbf9fc2517099faafc1e0443a3971d9af90f7f
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: claude-opus-5-5

Signed-off-by: cinereal <cinereal@riseup.net>
---
 lib/licenses/licenses.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
index 9e72f8e290ef..7dfe8803bc72 100644
--- a/lib/licenses/licenses.nix
+++ b/lib/licenses/licenses.nix
@@ -650,6 +650,9 @@ lib.mapAttrs mkLicense (
     fraunhofer-fdk = {
       fullName = "Fraunhofer FDK AAC Codec Library";
       spdxId = "FDK-AAC";
+      # "You may use this FDK AAC Codec software or modifications thereto only for
+      # purposes that are authorized by appropriate patent licenses."
+      needsPatentGrant = true;
     };
 
     free = {
