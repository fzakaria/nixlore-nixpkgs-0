From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminal-toys: cleanup
Date: Wed, 30 Jul 2025 07:06:20 +0000
Message-ID: <429480.rc2241728024@nixpkgs.nixlore.dev>
In-Reply-To: <429480.patch.80a0c113b2c0@nixpkgs.nixlore.dev>
References: <429480@nixpkgs.nixlore.dev> <429480.patch.80a0c113b2c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429480#discussion_r2241728024
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminal-toys/package.nix b/pkgs/by-name/te/terminal-toys/package.nix
> @@ -17,10 +19,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = {
>      description = "Screensavers for your terminal";
>      homepage = "https://github.com/Seebass22/terminal-toys";
> -    changelog = "https://github.com/Seebass22/terminal-toys/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    changelog = "https://github.com/Seebass22/terminal-toys/blob/${finalAttrs.version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/Seebass22/terminal-toys/blob/v${finalAttrs.version}/CHANGELOG.md";
```
