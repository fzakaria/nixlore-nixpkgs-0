From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] [Backport release-26.05] opencode{,-desktop}: 1.15.10 -> 1.19.3
Date: Sun, 08 Nov 2026 09:53:01 +0000
Message-ID: <584289.rc4505788971@nixpkgs.nixlore.dev>
In-Reply-To: <584289.patch.853c80ef2714@nixpkgs.nixlore.dev>
References: <584289@nixpkgs.nixlore.dev> <584289.patch.853c80ef2714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584289#discussion_r4505788971
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -144,8 +150,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        (lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
>          mkdir -p $out/Applications $out/bin
>          mv packages/desktop/dist/mac*/OpenCode.app "$out/Applications/OpenCode.app"
> -        ln -s "$out/Applications/OpenCode.app/Contents/MacOS/OpenCode" $out/bin/OpenCode
> -      '')
> +        ln -s "$out/Applications/OpenCode.app/Contents/MacOS/OpenCode" $out/bin/opencode-desktop
> +'')

style: fix the indent treefmt wanted

https://github.com/NixOS/nixpkgs/actions/runs/42344700555/job/128319915897?pr=584289#step:4:437

Thanks for the backport, it's in good shape.

```suggestion
      '')
```
