From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustcast: mark as vulnerable
Date: Sat, 17 Oct 2026 10:56:44 +0000
Message-ID: <568225.rc4302425036@nixpkgs.nixlore.dev>
In-Reply-To: <568225.patch.2f8a053ab773@nixpkgs.nixlore.dev>
References: <568225@nixpkgs.nixlore.dev> <568225.patch.2f8a053ab773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568225#discussion_r4302425036
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustcast/package.nix b/pkgs/by-name/ru/rustcast/package.nix
> @@ -31,5 +31,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      license = lib.licenses.mit;
>      platforms = lib.platforms.darwin;
>      maintainers = with lib.maintainers; [ eveeifyeve ];
> +    knownVulnerabilities = [
> +      ''
> +        'rustcast' is unmaintained upstream, Migrate to 'viciane', if possible

```suggestion
        'rustcast' is unmaintained upstream, Migrate to 'vicinae', if possible
```
