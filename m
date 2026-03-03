From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Tue, 03 Mar 2026 20:21:21 +0000
Message-ID: <495303.rc2880297362@nixpkgs.nixlore.dev>
In-Reply-To: <495303.rc2876887439@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev> <495303.rc2876887439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#discussion_r2880297362
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/contracts/default.nix b/nixos/tests/contracts/default.nix
> @@ -0,0 +1,4 @@
> +{ runTest }:
> +{
> +  secrets-hardocded-secret = runTest ./secrets/hardcoded-secret.nix;

It took me a while to see it :sweat_smile:
