From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opengist: init module
Date: Sun, 27 Jul 2025 07:32:05 +0000
Message-ID: <428674.rc2233829106@nixpkgs.nixlore.dev>
In-Reply-To: <428674.patch.5973dd62eb11@nixpkgs.nixlore.dev>
References: <428674@nixpkgs.nixlore.dev> <428674.patch.5973dd62eb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428674#discussion_r2233829106
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/opengist.nix b/nixos/modules/services/development/opengist.nix
> @@ -0,0 +1,194 @@
> [...]
> +        description = ''
> +          Extra configuration options to append or override.
> +          For available and default option values reference the
> +          [Opengist configuration cheat sheet](https://opengist.io/docs/configuration/cheat-sheet.html).
> +
> +          Do not use this for secrets, values here will be world-readable in the
> +          nix store.
> +          Use <option>services.opengist.environmentFiles</option> for secrets.

```suggestion
          Use {option}`services.opengist.environmentFiles` for secrets.
```
