From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misskey: 2026.10.0 -> 2026.10.1
Date: Tue, 03 Nov 2026 17:00:27 +0000
Message-ID: <582697.rc4457901617@nixpkgs.nixlore.dev>
In-Reply-To: <582697.rc4457461922@nixpkgs.nixlore.dev>
References: <582697@nixpkgs.nixlore.dev> <582697.rc4457461922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582697#discussion_r4457901617
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/misskey/package.nix b/pkgs/by-name/mi/misskey/package.nix
> @@ -44,6 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
>          "resolve('/run/misskey/default.json')"
>      substituteInPlace {.,packages/backend}/package.json \
>        --replace-fail "pnpm compile-config && " ""
> +    substituteInPlace pnpm-workspace.yaml \
> +      --replace-fail 'engineStrict: true' 'engineStrict: false'

Yeah sure, i actually meant to place a comment but it got lost it seems :sweat_smile:
