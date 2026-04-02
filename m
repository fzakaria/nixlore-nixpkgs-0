From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lasuite-meet{,-frontend}: 1.12.0 -> 1.13.0
Date: Thu, 02 Apr 2026 12:56:59 +0000
Message-ID: <506012.rc3027889649@nixpkgs.nixlore.dev>
In-Reply-To: <506012.patch.75b3a80c47cb@nixpkgs.nixlore.dev>
References: <506012@nixpkgs.nixlore.dev> <506012.patch.75b3a80c47cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506012#discussion_r3027889649
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasuite-meet/package.nix b/pkgs/by-name/la/lasuite-meet/package.nix
> @@ -13,14 +13,15 @@ in
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "suitenumerique";
>      repo = "meet";
>      tag = "v${version}";
> -    hash = "sha256-xm9NhsoM4ggLdtULfiUqJkB41n8q6eS8g4Q/zBaKRbs=";
> +    hash = "sha256-OCW/8JIysegeB0XKfOe6tbYi/TV0NHFvwybalg96maM=";
> +    # hash = lib.fakeHash;

```suggestion
```

Most packages can also be updated using `nix-update` so you don't have to manually replace the hashes :)
