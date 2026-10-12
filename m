From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototext: 0.3.0 -> 0.3.3
Date: Mon, 12 Oct 2026 09:16:14 +0000
Message-ID: <573094.rc4246388965@nixpkgs.nixlore.dev>
In-Reply-To: <573094.patch.82d7533209d7@nixpkgs.nixlore.dev>
References: <573094@nixpkgs.nixlore.dev> <573094.patch.82d7533209d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573094#discussion_r4246388965
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prototext/package.nix b/pkgs/by-name/pr/prototext/package.nix
> @@ -70,7 +69,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        lossless.
>      '';
>      homepage = "https://github.com/douzebis/prototools";
> -    changelog = "https://github.com/douzebis/prototools/blob/${finalAttrs.src.rev}/CHANGELOG.md";
> +    changelog = "https://github.com/douzebis/prototools/blob/${finalAttrs.src.tag}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/douzebis/prototools/blob/${finalAttrs.src.rev}/CHANGELOG.md";
```
No, it's better to use `rev` here as it behaves better when users override `src`.
