From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocq-mcp: init at 0.3.1-unstable-2026-07-21; python3Packages.pytanque: init at 0.2.2
Date: Sun, 19 Jul 2026 13:08:17 +0000
Message-ID: <542647.rc3610607096@nixpkgs.nixlore.dev>
In-Reply-To: <542647.rc3608568648@nixpkgs.nixlore.dev>
References: <542647@nixpkgs.nixlore.dev> <542647.rc3608568648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542647#discussion_r3610607096
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rocq-mcp/package.nix b/pkgs/by-name/ro/rocq-mcp/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "LLM4Rocq";
> +    repo = "rocq-mcp";
> +    rev = "4d76657d9af0dfc474c7e1eecc8434bf25d22b76";
> +    hash = "sha256-S+uDDNz2Mefif81JgL0R4bu6E0PmoJ8xVYPREubxvpo=";
> +  };
> +

Oops, yes, as per https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#patches

https://github.com/NixOS/nixpkgs/blob/6bdef96781188083a828ab9955d308b9ed657feb/pkgs/README.md?plain=1#L652
