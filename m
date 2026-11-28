From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp-bin: drop
Date: Sat, 28 Nov 2026 06:56:40 +0000
Message-ID: <594421.rc4725923374@nixpkgs.nixlore.dev>
In-Reply-To: <594421.patch.aed803369ae8@nixpkgs.nixlore.dev>
References: <594421@nixpkgs.nixlore.dev> <594421.patch.aed803369ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594421#discussion_r4725923374
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -929,8 +928,10 @@ mapAliases {
>    flattenReferencesGraph = warnAlias "'flattenReferencesGraph' has been renamed to 'flatten-references-graph'" flatten-references-graph; # Added 2026-02-08
>    flclash = throw "'flclash' has been removed due to low number of users and lack of maintenance."; # Added 2026-08-17
>    flint3 = flint; # Added 2025-09-21
> -  floorp = throw "floorp has been replaced with floorp-bin, as building from upstream sources has become unfeasible starting with version 12.x"; # Added 2025-09-06
> -  floorp-unwrapped = throw "floorp-unwrapped has been replaced with floorp-bin-unwrapped, as building from upstream sources has become unfeasible starting with version 12.x"; # Added 2025-09-06
> +  floorp = throw "'floorp' has been removed, as building from upstream sources has become unfeasible starting with version 12.x"; # Added 2025-09-06
> +  floorp-bin = throw "'floorp-bin' has been removed due to limited maintainer capacity to keep up with updates, as well as no committer beeing listed as maintainer."; # Added 2026-11-27
> +  floorp-bin-unwrapped = throw "'floorp-bin-unwrapped' has been removed due to limited maintainer capacity to keep up with updates, as well as no committer beeing listed as maintainer."; # Added 2026-11-27

```suggestion
  floorp-bin-unwrapped = throw "'floorp-bin-unwrapped' has been removed due to limited maintainer capacity to keep up with updates, as well as no committer being listed as maintainer."; # Added 2026-11-27
```
