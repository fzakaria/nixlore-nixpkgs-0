From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sointu: init at 0.4.1-unstable-2025-08-13
Date: Sat, 16 Aug 2025 00:01:31 +0000
Message-ID: <433507.rc2280042498@nixpkgs.nixlore.dev>
In-Reply-To: <433507.patch.b976804e14c6@nixpkgs.nixlore.dev>
References: <433507@nixpkgs.nixlore.dev> <433507.patch.b976804e14c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433507#discussion_r2280042498
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sointu/package.nix b/pkgs/by-name/so/sointu/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    "cmd/sointu-compile"
> +    "cmd/sointu-play"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Fork of 4klang that can target 386, amd64 and WebAssembly.";

```suggestion
    description = "Fork of 4klang that can target 386, amd64 and WebAssembly";
```
Not end with a period
