From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] elixir_1_17: set maximum OTP version of 27
Date: Fri, 18 Jul 2025 16:18:55 +0000
Message-ID: <426433.patch.e0335f12f65c@nixpkgs.nixlore.dev>
In-Reply-To: <426433@nixpkgs.nixlore.dev>
References: <426433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426433/commits/e0335f12f65c68649958c5d4240578323f838005
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hexdocs.pm/elixir/compatibility-and-deprecations.html
(cherry picked from commit ffd70542a12b1d01bd103adeec3946dd0e6c3a79)
---
 pkgs/development/interpreters/elixir/1.17.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/elixir/1.17.nix b/pkgs/development/interpreters/elixir/1.17.nix
index 41d72d2ff907..32d6654e11d5 100644
--- a/pkgs/development/interpreters/elixir/1.17.nix
+++ b/pkgs/development/interpreters/elixir/1.17.nix
@@ -4,5 +4,6 @@ mkDerivation {
   sha256 = "sha256-7Qo6y0KAQ9lwD4oH+7wQ4W5i6INHIBDN9IQAAsYzNJw=";
   # https://hexdocs.pm/elixir/1.17.3/compatibility-and-deprecations.html#compatibility-between-elixir-and-erlang-otp
   minimumOTPVersion = "25";
+  maximumOTPVersion = "27";
   escriptPath = "lib/elixir/scripts/generate_app.escript";
 }
