From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Mon, 04 Aug 2025 07:40:53 +0000
Message-ID: <430180.rc2250669922@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2250669922
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elogind/package.nix b/pkgs/by-name/el/elogind/package.nix
> @@ -154,7 +154,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      homepage = "https://github.com/elogind/elogind";
> -    description = ''The systemd project's "logind", extracted to a standalone package'';
> +    description = ''Systemd project's "logind", extracted to a standalone package'';

Seems like other descriptions use single quotes within:

```suggestion
    description = "Systemd project's 'logind', extracted to a standalone package";
```
