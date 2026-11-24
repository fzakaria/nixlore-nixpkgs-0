From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] beam27Packages.erlang: 27.3.4.19 -> 27.3.4.20
Date: Tue, 24 Nov 2026 20:10:07 +0000
Message-ID: <592693.patch.f84e1d3266da@nixpkgs.nixlore.dev>
In-Reply-To: <592693@nixpkgs.nixlore.dev>
References: <592693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592693/commits/f84e1d3266da98578b510cd1784f19c4a17f2725
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/otp/releases/tag/OTP-27.3.4.20
(cherry picked from commit 0445f9734673b5ce9794f893757e09aae9b44392)
---
 pkgs/development/interpreters/erlang/27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/27.nix b/pkgs/development/interpreters/erlang/27.nix
index aa78964c03c2..ae8f1cde20b7 100644
--- a/pkgs/development/interpreters/erlang/27.nix
+++ b/pkgs/development/interpreters/erlang/27.nix
@@ -1,6 +1,6 @@
 genericBuilder:
 
 genericBuilder {
-  version = "27.3.4.19";
-  hash = "sha256-C063keymnQ43LN0AOyG9CsiVCoaitgXHG1hhvM2iTvo=";
+  version = "27.3.4.20";
+  hash = "sha256-HPuiLm2mH+KlWOvtLufcn81sxEqNqc2XZ1fhazf98mA=";
 }
