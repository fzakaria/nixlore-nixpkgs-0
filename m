From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: verify that capabilities strings are valid
Date: Mon, 27 Jul 2026 08:17:31 +0000
Message-ID: <502310.rc3655464882@nixpkgs.nixlore.dev>
In-Reply-To: <502310.patch.6b93582064b5@nixpkgs.nixlore.dev>
References: <502310@nixpkgs.nixlore.dev> <502310.patch.6b93582064b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502310#discussion_r3655464882
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -363,6 +363,7 @@ in
>      system.checks = lib.singleton (
>        pkgs.runCommand "ensure-all-wrappers-paths-exist"

I wonder... is `runCommand` even correct here, or should this be `runCommandLocal`? Everyone has different wrappers on their system. But either way not your problem, may be worth investigating some other time, feel free to just dismiss.
