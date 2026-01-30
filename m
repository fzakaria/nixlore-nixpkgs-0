From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-resty-hmac-ffi: init at 0.06-1
Date: Fri, 30 Jan 2026 14:30:29 +0000
Message-ID: <484635.rc2746584203@nixpkgs.nixlore.dev>
In-Reply-To: <484635.rc2737814360@nixpkgs.nixlore.dev>
References: <484635@nixpkgs.nixlore.dev> <484635.rc2737814360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484635#discussion_r2746584203
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -444,6 +444,12 @@ in
>      '';
>    };
>  
> +  lua-resty-hmac-ffi = prev.lua-resty-hmac-ffi.overrideAttrs {
> +    postConfigure = ''
> +      rockspecFilename=rockspec/''${rockspecFilename}

I don't fully understand how the generation works because none of what I ran succeeded but I did get this diff at some point. But the `csv` content for this package did include a link to the rockspec in one of my iterations which might've been used for the generated package.

The solution here might be to add that in, but I couldn't get the update script to run successfully with any valid csv.
