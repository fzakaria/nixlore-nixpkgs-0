From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.heirline-components-nvim: init at 2026-02-25
Date: Fri, 05 Jun 2026 11:00:19 +0000
Message-ID: <528312.rc3362189083@nixpkgs.nixlore.dev>
In-Reply-To: <528312.patch.d55578dcc4db@nixpkgs.nixlore.dev>
References: <528312@nixpkgs.nixlore.dev> <528312.patch.d55578dcc4db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528312#discussion_r3362189083
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1753,6 +1753,10 @@ assertNoAdditions {
>      checkInputs = [ self.telescope-nvim ];
>    };
>  
> +  heirline-components-nvim = super.heirline-components-nvim.overrideAttrs {
> +    nvimRequireCheck = "heirline-components";

```suggestion
  heirline-components-nvim = super.heirline-components-nvim.overrideAttrs {
    # attempt to index local 'config' (a nil value)
    nvimRequireCheck = "heirline-components";
```
