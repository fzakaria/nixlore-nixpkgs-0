From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] various: fix sys libs, modernize
Date: Sun, 08 Nov 2026 10:43:34 +0000
Message-ID: <584850.rc4505924840@nixpkgs.nixlore.dev>
In-Reply-To: <584850.patch.b1c6e893a819@nixpkgs.nixlore.dev>
References: <584850@nixpkgs.nixlore.dev> <584850.patch.b1c6e893a819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584850#discussion_r4505924840
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hg/hgrep/package.nix b/pkgs/by-name/hg/hgrep/package.nix
> @@ -32,8 +37,9 @@ rustPlatform.buildRustPackage {
>    meta = {
>      description = "Grep with human-friendly search results";
>      homepage = "https://github.com/rhysd/hgrep";
> +    changelog = "https://github.com/rhysd/hgrep/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/rhysd/hgrep/releases/tag/${finalAttrs.src.tag}";
```
nit
