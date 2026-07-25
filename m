From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cutefetch: init at 3.3.0
Date: Sat, 25 Jul 2026 20:33:50 +0000
Message-ID: <543971.rc3650978129@nixpkgs.nixlore.dev>
In-Reply-To: <543971.patch.f16c5d14d6e8@nixpkgs.nixlore.dev>
References: <543971@nixpkgs.nixlore.dev> <543971.patch.f16c5d14d6e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543971#discussion_r3650978129
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cutefetch/package.nix b/pkgs/by-name/cu/cutefetch/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    xprop
> +  ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postPatch = ''
> +    patchShebangs --host cutefetch
> +  '';

```suggestion
```
As long as `bash` (or `bashNonInteractive`) is a `buildInput`, this will be taken care of in the fixup phase.
