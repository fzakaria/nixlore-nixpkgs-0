From: "Valentin Gagarin" <valentin@gagarin.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ci/OWNERS: remove fricklerhandwerk from docs
Date: Mon, 15 Dec 2025 08:33:16 +0000
Message-ID: <470958.patch.f7df744aa466@nixpkgs.nixlore.dev>
In-Reply-To: <470958@nixpkgs.nixlore.dev>
References: <470958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470958/commits/f7df744aa466cde3c46efe9ddd75935ba2087ceb
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 19100d11b58e..3f01805dc413 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -115,9 +115,9 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @NixOS/nix-team @raitobeza
 /nixos/modules/system/activation/bootspec.cue         @grahamc @cole-h @raitobezarius
 
 # NixOS Render Docs
-/pkgs/by-name/ni/nixos-render-docs @fricklerhandwerk @GetPsyched @hsjobeki
-/doc/redirects.json                @fricklerhandwerk @GetPsyched @hsjobeki
-/nixos/doc/manual/redirects.json   @fricklerhandwerk @GetPsyched @hsjobeki
+/pkgs/by-name/ni/nixos-render-docs @GetPsyched @hsjobeki
+/doc/redirects.json                @GetPsyched @hsjobeki
+/nixos/doc/manual/redirects.json   @GetPsyched @hsjobeki
 
 # NixOS integration test driver
 /nixos/lib/test-driver  @tfc
