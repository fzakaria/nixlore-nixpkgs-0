From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttt: init at 1.8.0
Date: Wed, 07 Oct 2026 09:31:06 +0000
Message-ID: <566783.rc4205282916@nixpkgs.nixlore.dev>
In-Reply-To: <566783.patch.d7207e651f33@nixpkgs.nixlore.dev>
References: <566783@nixpkgs.nixlore.dev> <566783.patch.d7207e651f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566783#discussion_r4205282916
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttt/package.nix b/pkgs/by-name/tt/ttt/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +          gitMinimal
> +          ripgrep
> +        ]
> +      }
> +  '';
> +
> +  meta = {
> +    description = "Terminal Text Tool: The IDE that lives in your terminal";

> *meta.description must: [...] Not start with the package name.*
```suggestion
    description = "IDE that lives in your terminal";
```
