From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autobrr: drop unused typescript
Date: Thu, 10 Sep 2026 10:30:07 +0000
Message-ID: <560532.rc3978109620@nixpkgs.nixlore.dev>
In-Reply-To: <560532.patch.e2384126739c@nixpkgs.nixlore.dev>
References: <560532@nixpkgs.nixlore.dev> <560532.patch.e2384126739c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560532#discussion_r3978109620
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
> @@ -32,7 +32,7 @@ let
>        nodejs
>        pnpmConfigHook
>        pnpm_11
> -      typescript_5
> +      typescript_7

`nix build .#autobrr.autobrr-web` passes even after removing `typescript_5` from `nativeBuildInputs`.
Can we just drop this dependency?

```suggestion
```
