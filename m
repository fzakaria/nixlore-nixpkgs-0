From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssh-copy-id: set pname and version
Date: Thu, 22 Jan 2026 07:22:13 +0000
Message-ID: <482571.patch.2bd7eebb6e43@nixpkgs.nixlore.dev>
In-Reply-To: <482571@nixpkgs.nixlore.dev>
References: <482571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482571/commits/2bd7eebb6e43da59b8779c164fa4bf18bd5d3827
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/copyid.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/openssh/copyid.nix b/pkgs/tools/networking/openssh/copyid.nix
index e8d6f4b3f388..19e858424147 100644
--- a/pkgs/tools/networking/openssh/copyid.nix
+++ b/pkgs/tools/networking/openssh/copyid.nix
@@ -6,6 +6,8 @@
 
 runCommand "ssh-copy-id-${openssh.version}"
   {
+    pname = "ssh-copy-id";
+    inherit (openssh) version;
     outputs = [
       "out"
       "man"
