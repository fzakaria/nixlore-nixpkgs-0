From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.license: add JSON, vimPlugins.barbar-nvim: set license
Date: Fri, 08 May 2026 13:09:56 +0000
Message-ID: <518023.rc3208853871@nixpkgs.nixlore.dev>
In-Reply-To: <518023.rc3208247494@nixpkgs.nixlore.dev>
References: <518023@nixpkgs.nixlore.dev> <518023.rc3208247494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518023#discussion_r3208853871
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
> @@ -870,6 +865,12 @@ lib.mapAttrs mkLicense (
>        fullName = "ISC License";
>      };
>  
> +    json = {
> +      spdxId = "JSON";
> +      fullName = "JSON License";
> +      free = false;

IANAL, but I'd think this clause add a restriction only on use and not distribution. 

However, yes I'm pretty sure some of our users will download this for Evil, so in order to follow the spirit of the author we should prevent that.
