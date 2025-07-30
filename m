From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Wed, 30 Jul 2025 14:37:22 +0000
Message-ID: <429553.rc2242928422@nixpkgs.nixlore.dev>
In-Reply-To: <429553.patch.ddefab083924@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev> <429553.patch.ddefab083924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#discussion_r2242928422
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/audit.nix b/nixos/tests/audit.nix
> @@ -0,0 +1,24 @@
> +{

this test should probably added to the audit package `passthru.tests`
