From: "Michael Lundquist" <michaellundquist7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Michael Lundquist 2025-09-29T21:51:43-04:00 master - running nix fmt
Date: Tue, 30 Sep 2025 01:13:20 +0000
Message-ID: <447359.patch.23fa82a23442@nixpkgs.nixlore.dev>
In-Reply-To: <447359@nixpkgs.nixlore.dev>
References: <447359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447359/commits/23fa82a234423a16fcbda0deffd28d4f1c426ab0
X-GitHub-Login: user-name-is-taken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index cccc867fb54b..bcdad6f70ddf 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -1201,7 +1201,6 @@ with self;
     ];
   };
 
-
   Appcpanminus = buildPerlPackage {
     pname = "App-cpanminus";
     version = "1.7047";
