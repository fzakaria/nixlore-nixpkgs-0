From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mympd: use Lua 5.5
Date: Sun, 11 Oct 2026 08:26:33 +0000
Message-ID: <572508.rc4240869222@nixpkgs.nixlore.dev>
In-Reply-To: <572508.patch.03dc359261ae@nixpkgs.nixlore.dev>
References: <572508@nixpkgs.nixlore.dev> <572508.patch.03dc359261ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572508#discussion_r4240869222
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mympd/package.nix b/pkgs/by-name/my/mympd/package.nix
> @@ -27,21 +28,30 @@ stdenv.mkDerivation (finalAttrs: {
>      sha256 = "sha256-OwTYcyiRT/2K09UirhcNobXo1g9aDpz7eh5OYtA0eIo=";
>    };
>  
> +  # Backport the Lua 5.5 dump fix until it is included in a release.
> +  patches = [
> +    (fetchpatch2 {

```suggestion
  patches = [
    # Backport the Lua 5.5 dump fix until it is included in a release.
    (fetchpatch2 {
```
