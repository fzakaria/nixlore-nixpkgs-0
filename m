From: "panicrune" <panicrune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.9 -> 0.5.10
Date: Sun, 21 Jun 2026 08:02:32 +0000
Message-ID: <533664.rc3448101791@nixpkgs.nixlore.dev>
In-Reply-To: <533664.patch.47d2fffb5b40@nixpkgs.nixlore.dev>
References: <533664@nixpkgs.nixlore.dev> <533664.patch.47d2fffb5b40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533664#discussion_r3448101791
X-GitHub-Login: panicrune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
> @@ -38,17 +38,17 @@ let
> [...]
>  
>    src = fetchFromGitea {
>      domain = "forgejo.ellis.link";
>      owner = "continuwuation";
>      repo = "continuwuity";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-4zs26kTqwkJV7x+Sm12LnR02bbyH0f6Itbz7bDKUyts=";
> +    hash = "sha256-oevEGYlAK/rMJhm200CkwerT5oVak8sJj0Fa6r6+J/Q=";

```suggestion
    hash = "sha256-7Wevaqg8Orim2BBA6amP/362IFRw2Fww3cF9mwbbnlM=";
```
