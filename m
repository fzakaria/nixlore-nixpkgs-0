From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nix-daemon-firewall: Add a module to firewall FODs
Date: Wed, 10 Dec 2025 17:08:25 +0000
Message-ID: <464613.rc2607512434@nixpkgs.nixlore.dev>
In-Reply-To: <464613.patch.7ea17890e596@nixpkgs.nixlore.dev>
References: <464613@nixpkgs.nixlore.dev> <464613.patch.7ea17890e596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464613#discussion_r2607512434
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nix-daemon-firewall.nix b/nixos/tests/nix-daemon-firewall.nix
> @@ -0,0 +1,238 @@
> [...]
> +  # Fetches a file from localhost
> +  localhostFetcher = mkFetcher {
> +    name = "localhost";
> +    url = "http://127.0.0.1/a";
> +    hash = hashes.a;
> +  };
> +
> +  # Generates a file but tires to resolve via DNS first

```suggestion
  # Generates a file but tries to resolve via DNS first
```
