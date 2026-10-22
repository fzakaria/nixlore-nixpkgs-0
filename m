From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Thu, 22 Oct 2026 15:25:26 +0000
Message-ID: <547171.rc4350220570@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc4333225651@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc4333225651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r4350220570
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/secrets/example/basic-config/default.nix b/nixos/modules/security/secrets/example/basic-config/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +    # NOTE: do *not* do this with real keys!!! This will copy the keys to the
> +    # world-readable Nix store (for flake users, that is), which is most
> +    # probably not what you want!
> +    #
> +    # We're only doing it this way in order to keep the example portable
> +    # (absolute paths would break it on other people's machines!).
> +    settings.store.age.identity.host = toString ../common/key-host.txt;

Yeah, that's kind of the reason all the comments are there :p I will maybe try to make the example use env vars just to show people how to do it, I guess...
