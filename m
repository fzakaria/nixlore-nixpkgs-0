From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.license: add JSON, vimPlugins.barbar-nvim: set license
Date: Fri, 08 May 2026 11:08:48 +0000
Message-ID: <518023.rc3208243647@nixpkgs.nixlore.dev>
In-Reply-To: <518023.patch.1a3f63b09c8d@nixpkgs.nixlore.dev>
References: <518023@nixpkgs.nixlore.dev> <518023.patch.1a3f63b09c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518023#discussion_r3208243647
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
> @@ -865,6 +865,12 @@ lib.mapAttrs mkLicense (
>        fullName = "ISC License";
>      };
>  
> +    json = {
> +      spdxId = "JSON";
> +      fullName = "JSON License";
> +      free = false;
> +    };

The [JSON license](https://spdx.org/licenses/JSON.html) is just a MIT license with one additional sentence

> The Software shall be used for Good, not Evil.

Which technically [disqualifies it as an open source license](https://www.blackduck.com/blog/json-license-limitations.html).

So... JSON is proprietary, I guess?
