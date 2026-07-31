From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Fri, 31 Jul 2026 23:45:49 +0000
Message-ID: <547493.rc3693968223@nixpkgs.nixlore.dev>
In-Reply-To: <547493.patch.abf51656f8eb@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.patch.abf51656f8eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3693968223
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/kenjutu-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/kenjutu-nvim/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +}:
> +let
> +  src = fetchFromGitHub {
> +    owner = "Yuki-bun";
> +    repo = "kenjutu";
> +    tag = "kjn/v${version}";
> +    inherit hash;
> +  };

```suggestion
}:
let
  version = "0.2.4";

  src = fetchFromGitHub {
    owner = "Yuki-bun";
    repo = "kenjutu";
    tag = "kjn/v${version}";
    hash = "sha256-Ogf8B/h8RZozeZH20YPFs7+3kBWduRuNOkwiKpj+8Hc=";
  };
```
