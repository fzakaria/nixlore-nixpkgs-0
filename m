From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] why3find: fix darwin build, modernize
Date: Mon, 24 Nov 2025 15:51:58 +0000
Message-ID: <464602.rc2556830860@nixpkgs.nixlore.dev>
In-Reply-To: <464602.patch.da18868085c2@nixpkgs.nixlore.dev>
References: <464602@nixpkgs.nixlore.dev> <464602.patch.da18868085c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464602#discussion_r2556830860
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/why3find/package.nix b/pkgs/by-name/wh/why3find/package.nix
> @@ -1,32 +1,49 @@
> [...]
>      yojson
>      zmq
>    ];
>  
> +  doCheck = true;
> +
> +  nativeCheckInputs = [
> +    alt-ergo

```suggestion
    alt-ergo.bin
```

This might save bandwidth.
