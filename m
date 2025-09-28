From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/profiles/bashless: init
Date: Sun, 28 Sep 2025 19:11:57 +0000
Message-ID: <435428.rc2386279276@nixpkgs.nixlore.dev>
In-Reply-To: <435428.rc2383591373@nixpkgs.nixlore.dev>
References: <435428@nixpkgs.nixlore.dev> <435428.rc2383591373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435428#discussion_r2386279276
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/activation/bashless.nix b/nixos/tests/activation/bashless.nix
> @@ -0,0 +1,49 @@
> [...]
> +# with the bashless profile. For this, however, we have to re-enable bash. It
> +# thus, doesn't really test much of the behavior we care about.
> +
> +{ lib, ... }:
> +
> +{
> +
> +  name = "activation-bashless";

I agree that it doesn't really test everything what we want to test. However, I view it as a smoke test that quickly tells me if something is majorly wrong with the bashless profile and I think it's very useful in that (and has served me well during development).

Eventually I'd want a test like you describe it but do we need to do it in this PR or can we follow up on it?
