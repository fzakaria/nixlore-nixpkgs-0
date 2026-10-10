From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snooze: enable strictDeps and structuredAttrs
Date: Sat, 10 Oct 2026 22:01:23 +0000
Message-ID: <572616.patch.2d73c8054ef9@nixpkgs.nixlore.dev>
In-Reply-To: <572616@nixpkgs.nixlore.dev>
References: <572616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572616/commits/2d73c8054ef9107628e3bdbc15916fa6a198d705
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snooze/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sn/snooze/package.nix b/pkgs/by-name/sn/snooze/package.nix
index 179c146f6712..64cc45a97fbd 100644
--- a/pkgs/by-name/sn/snooze/package.nix
+++ b/pkgs/by-name/sn/snooze/package.nix
@@ -6,6 +6,10 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "snooze";
   version = "0.6";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "leahneukirchen";
     repo = "snooze";
