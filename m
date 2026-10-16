From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sourceHighlight: rename to source-highlight, cleanup
Date: Fri, 16 Oct 2026 12:04:26 +0000
Message-ID: <534382.rc4294453270@nixpkgs.nixlore.dev>
In-Reply-To: <534382.patch.d0733546ceed@nixpkgs.nixlore.dev>
References: <534382@nixpkgs.nixlore.dev> <534382.patch.d0733546ceed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534382#discussion_r4294453270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/source-highlight/package.nix b/pkgs/by-name/so/source-highlight/package.nix
> @@ -100,7 +102,11 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      homepage = "https://www.gnu.org/software/src-highlite/";
>      license = lib.licenses.gpl3Plus;
> -    platforms = lib.platforms.unix;
> -    maintainers = with lib.maintainers; [ SuperSandro2000 ];
> +    mainProgram = "source-highlight";
> +    maintainers = with lib.maintainers; [
> +      SuperSandro2000

```suggestion
```
