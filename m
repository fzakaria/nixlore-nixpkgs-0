From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Tue, 28 Jul 2026 21:47:54 +0000
Message-ID: <540530.rc3669415629@nixpkgs.nixlore.dev>
In-Reply-To: <540530@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#discussion_r3669415629
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/noctalia-greeter.nix b/nixos/modules/programs/noctalia-greeter.nix
> @@ -0,0 +1,123 @@
> [...]
> +    };
> +
> +    settings = mkOption {
> +      description = ''
> +        Settings for noctalia-greeter written to greeter.toml.
> +
> +        Note that it also can contain some state, like the most recently used
> +        session, which will be clobbered on re-activation. This is due to an

clobbered on every activation and boot
