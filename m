From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/utils: Add support for LoadCredential= with genJqSecretsReplacementSnippet
Date: Sat, 18 Oct 2025 12:31:22 +0000
Message-ID: <453185.rc2442397751@nixpkgs.nixlore.dev>
In-Reply-To: <453185.patch.b615f1825dd7@nixpkgs.nixlore.dev>
References: <453185@nixpkgs.nixlore.dev> <453185.patch.b615f1825dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453185#discussion_r2442397751
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -229,14 +229,36 @@ let
> [...]
>  
>        in the attrset replaced with the contents of the file
>        "/path/to/secret" in the output JSON.
>  
> +      The first argument exposes the following options:
> +
> +      - attr: The name of the secret attribute that will be processed, defaults to "_secret"
> +      - laodCredential: A boolean determining whether the script should load secrets directly (false)

```suggestion
      - loadCredential: A boolean determining whether the script should load secrets directly (false)
```
