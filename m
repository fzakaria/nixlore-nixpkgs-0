From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hanko: 0.5.4 -> 1.1.2
Date: Sun, 19 Apr 2026 07:34:43 +0000
Message-ID: <502017.rc3106447885@nixpkgs.nixlore.dev>
In-Reply-To: <502017.patch.345e2b56e5b4@nixpkgs.nixlore.dev>
References: <502017@nixpkgs.nixlore.dev> <502017.patch.345e2b56e5b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502017#discussion_r3106447885
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hanko/package.nix b/pkgs/by-name/ha/hanko/package.nix
> @@ -8,16 +8,18 @@
> [...]
> -    hash = "sha256-9HRoXqZ3wdD6xf33tooEHiBWSZlggjUFomblwF4cFtA=";
> +    hash = "sha256-tmspfsIIxYa9fTPhHJrVRUcpC8gZ0R4prTLTDstuwbg=";
>    };
>  
> -  cargoHash = "sha256-wHvhlWi99igZ2gKAIcBYg207JrbQNCOjlcVttIy3MV0=";
> +  cargoHash = "sha256-IcQtG29qTQl4U0HwG+kvPT07RhSgUADtejV7ObWyjG0=";
> +
> +  doCheck = false;

Please add an in-code comment above with a short justification for disabling tests, e.g.,

```suggestion
  # Requires CA certificates which are not available in nix sandbox
  doCheck = false;
```
