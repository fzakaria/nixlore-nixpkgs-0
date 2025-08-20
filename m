From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yaziPlugins.recycle-bin: init at 1.0.0
Date: Wed, 20 Aug 2025 02:47:45 +0000
Message-ID: <435142.rc2286846838@nixpkgs.nixlore.dev>
In-Reply-To: <435142.patch.b2782b4176d0@nixpkgs.nixlore.dev>
References: <435142@nixpkgs.nixlore.dev> <435142.patch.b2782b4176d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435142#discussion_r2286846838
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix b/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "uhs-robert";
> +    repo = "recycle-bin.yazi";
> +    rev = "3f36069567b4602f841f2377c5f182f9a2480dea";
> +    hash = "sha256-1z92wbadcnljj019b1r89l38zyd0nnpm22m269502drbj65grlkz";
> +  };
> +
> +  meta = {
> +    description = "A Recycle Bin for Yazi with browse, restore, and cleanup capabilities";

```suggestion
    description = "Recycle Bin for Yazi with browse, restore, and cleanup capabilities";
```
Not start with the definite or an indefinite article
