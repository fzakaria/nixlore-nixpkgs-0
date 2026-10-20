From: "jwygoda" <jwygoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Tue, 20 Oct 2026 17:06:52 +0000
Message-ID: <438725.rc4327876329@nixpkgs.nixlore.dev>
In-Reply-To: <438725.rc4327768252@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.rc4327768252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r4327876329
X-GitHub-Login: jwygoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/atlantis.nix b/nixos/modules/services/web-apps/atlantis.nix
> @@ -0,0 +1,203 @@
> [...]
> +          with lib.types;
> +          attrsOf (oneOf [
> +            str
> +            int
> +            bool
> +            path
> +            package
> +          ]);

updated type and fixed tests
