From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Thu, 22 Oct 2026 15:43:56 +0000
Message-ID: <547171.rc4350427621@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc4333238481@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc4333238481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r4350427621
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/secrets/example/basic-config/default.nix b/nixos/modules/security/secrets/example/basic-config/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  ];
> +
> +  secrets = {
> +    backends.defaults.store = "plain";
> +    backends.defaults.prompt = "simple";
> +
> +    settings.store.age.publicKeys = [
> +      "age13ar5t7vvsssmckjhjtngy3p5y0v4k896ecjrxveql9ysu8gxhe9sdar3k3" # Host

I agree in principle, although this is an example backend that is explicitly asking not to be used in production (and is mostly there to showcase the API), so I'm not sure it particularly matters. I'll consider switching it over to using SSH keys though.
