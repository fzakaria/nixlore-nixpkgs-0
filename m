From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Mon, 08 Sep 2025 13:02:28 +0000
Message-ID: <427615.rc2330183445@nixpkgs.nixlore.dev>
In-Reply-To: <427615.patch.5bcba685c2f5@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev> <427615.patch.5bcba685c2f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2330183445
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dict/gcide/default.nix b/pkgs/servers/dict/gcide/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  sed-scripts = {
> +    check = ./sed-scripts/check.sed;
> +    fixes = ./sed-scripts/fixes.sed;
> +    post_webfilter = ./sed-scripts/post_webfilter.sed;
> +  };
> +
> +  _major_debver = "0.48";
> +  _debver = "${_major_debver}.5+nmu4";

```suggestion
  major_debver = "0.48";
  debver = "${major_debver}.5+nmu4";
```
those are already private
