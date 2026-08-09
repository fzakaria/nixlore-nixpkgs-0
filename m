From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.arktypeio.arkdark: init at 6.6.0
Date: Sun, 09 Aug 2026 07:58:38 +0000
Message-ID: <550676.rc3743097615@nixpkgs.nixlore.dev>
In-Reply-To: <550676.patch.a31fdcf0cea9@nixpkgs.nixlore.dev>
References: <550676@nixpkgs.nixlore.dev> <550676.patch.a31fdcf0cea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550676#discussion_r3743097615
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -361,6 +361,22 @@ let
> [...]
>        };
>  
> +      arktypeio.arkdark = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          publisher = "arktypeio";
> +          name = "arkdark";
> +          version = "6.6.0";
> +          sha256 = "sha256-9QsHaH8mXM7D7QE5+xTFrGyxh6MShPF9Wk0hFHpxk8A=";

```suggestion
          hash = "sha256-9QsHaH8mXM7D7QE5+xTFrGyxh6MShPF9Wk0hFHpxk8A=";
```
