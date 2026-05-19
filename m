From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Tue, 19 May 2026 19:20:20 +0000
Message-ID: <495731.rc3268991171@nixpkgs.nixlore.dev>
In-Reply-To: <495731.patch.f3d6ad49a2fc@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev> <495731.patch.f3d6ad49a2fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#discussion_r3268991171
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbit-manage.nix b/nixos/modules/services/torrent/qbit-manage.nix
> @@ -0,0 +1,447 @@
> [...]
> +
> +          cat = mkOption {
> +            description = "A mapping of categories and their associated paths.";
> +            type = attrsOf path;
> +            example = lib.literalExpression ''
> +              {
> +                sonarr = "/donwloads/completed/sonarr";
> +                radaarr = "/donwloads/completed/radaarr";

```suggestion
                sonarr = "/downloads/completed/sonarr";
                radaarr = "/downloads/completed/radaarr";
```
Small typo ;)
