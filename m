From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktable: 5.6.0 -> 5.6.2
Date: Fri, 09 Oct 2026 21:36:45 +0000
Message-ID: <570649.rc4234746157@nixpkgs.nixlore.dev>
In-Reply-To: <570649.patch.5939c8921d56@nixpkgs.nixlore.dev>
References: <570649@nixpkgs.nixlore.dev> <570649.patch.5939c8921d56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570649#discussion_r4234746157
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
> @@ -4,6 +4,8 @@
>    fetchurl,
>    withAi ? false,
>  
> +  writableTmpDirAsHomeHook,
> +

Not used anymore :)


```suggestion
```
