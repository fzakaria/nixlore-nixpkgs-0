From: =?utf-8?q?=D0=92=D0=B0=D1=81=D0=B8=D0=BB=D0=B8=D0=B9_=D0=9F=D1=83=D0=BF?= =?utf-8?q?=D0=BA=D0=B8=D0=BD?= <233729641+1def52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alt: top-level attrset reserved for overlaying onto
Date: Wed, 15 Oct 2025 15:15:30 +0000
Message-ID: <452282.patch.a755dba6b263@nixpkgs.nixlore.dev>
In-Reply-To: <452282@nixpkgs.nixlore.dev>
References: <452282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452282/commits/a755dba6b2634600a9b45cb3d8a046ef8c2f5aed
X-GitHub-Login: 1def52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2c59749b7bc..9ff1d859174d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14882,4 +14882,8 @@ with pkgs;
   davis = callPackage ../by-name/da/davis/package.nix {
     php = php83; # https://github.com/tchapi/davis/issues/195
   };
+
+  # Reserved namespace for overlaying onto.
+  # Never used within Nixpkgs.
+  alt = { };
 }
