From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-compose: 5.5.1 -> 5.6.0, disable compose-relay build
Date: Wed, 07 Oct 2026 07:20:47 +0000
Message-ID: <570501.rc4204150805@nixpkgs.nixlore.dev>
In-Reply-To: <570501.rc4204134945@nixpkgs.nixlore.dev>
References: <570501@nixpkgs.nixlore.dev> <570501.rc4204134945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570501#discussion_r4204150805
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-compose/package.nix b/pkgs/by-name/do/docker-compose/package.nix
> @@ -32,6 +32,7 @@ buildGoModule (finalAttrs: {
>  
>    doCheck = false;
>    doInstallCheck = true;
> +  excludedPackages = [ "relay" ];

```suggestion
  excludedPackages = [
    # ...
    "relay"
  ];
```
Can you put this in a code comment please?
