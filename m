From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/OWNERS: add CI team as owner for GitHub team syncing-related files
Date: Tue, 15 Sep 2026 01:19:12 +0000
Message-ID: <563403.patch.0d3204105922@nixpkgs.nixlore.dev>
In-Reply-To: <563403@nixpkgs.nixlore.dev>
References: <563403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563403/commits/0d3204105922ab295c20988b516285ae383eae81
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 3881625cfbaf..7f606fd5e464 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -32,8 +32,8 @@
 /lib/asserts.nix            @infinisil @hsjobeki @llakala
 /lib/path/*                 @infinisil @hsjobeki @llakala
 /lib/fileset                @infinisil @hsjobeki @llakala
-/maintainers/github-teams.json @infinisil @llakala
-/maintainers/computed-team-list.nix @infinisil @llakala
+/maintainers/github-teams.json @infinisil @llakala @NixOS/nixpkgs-ci
+/maintainers/computed-team-list.nix @infinisil @llakala @NixOS/nixpkgs-ci
 ## Standard environment–related libraries
 /lib/customisation.nix      @alyssais @NixOS/stdenv @llakala
 /lib/derivations.nix        @NixOS/stdenv @llakala
