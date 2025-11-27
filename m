From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.mne: remove disabled
Date: Thu, 27 Nov 2025 06:44:21 +0000
Message-ID: <465513.patch.310017f25723@nixpkgs.nixlore.dev>
In-Reply-To: <465513@nixpkgs.nixlore.dev>
References: <465513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465513/commits/310017f25723d6b9f88363a171247d1e37c9e053
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mne/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/mne/default.nix b/pkgs/development/python-modules/mne/default.nix
index f7373adc6c7c..29584c3cf335 100644
--- a/pkgs/development/python-modules/mne/default.nix
+++ b/pkgs/development/python-modules/mne/default.nix
@@ -21,7 +21,6 @@
   lazy-loader,
   h5io,
   pymatreader,
-  pythonOlder,
   procps,
   optipng,
 }:
@@ -31,8 +30,6 @@ buildPythonPackage rec {
   version = "1.11.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "mne-tools";
     repo = "mne-python";
