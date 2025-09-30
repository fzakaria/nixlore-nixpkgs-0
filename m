From: "Michael Lundquist" <michaellundquist7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Michael Lundquist 2025-09-29T21:27:37-04:00 master - removing perl5 license comment to fix formatting.
Date: Tue, 30 Sep 2025 01:13:19 +0000
Message-ID: <447359.patch.1e14fb1e40dc@nixpkgs.nixlore.dev>
In-Reply-To: <447359@nixpkgs.nixlore.dev>
References: <447359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447359/commits/1e14fb1e40dc4066bf6c24ac8a0402aeda9645b7
X-GitHub-Login: user-name-is-taken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d652ee228a7e..cccc867fb54b 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -11004,9 +11004,6 @@ with self;
     meta = {
       description = "Distribution::Metadata - gather distribution metadata in local";
       homepage = "https://metacpan.org/pod/Distribution::Metadata";
-      # license = with lib.licenses; [
-      #   perl5
-      # ];
     };
   };
 
