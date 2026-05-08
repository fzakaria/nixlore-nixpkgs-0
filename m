From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.license: add JSON, vimPlugins.barbar-nvim: set license
Date: Fri, 08 May 2026 11:32:38 +0000
Message-ID: <518023.rc3208359065@nixpkgs.nixlore.dev>
In-Reply-To: <518023.rc3208247494@nixpkgs.nixlore.dev>
References: <518023@nixpkgs.nixlore.dev> <518023.rc3208247494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518023#discussion_r3208359065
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

not sure who gets to decide that for nixpkgs, but:
- Linux Foundation says it is not free: https://spdx.org/licenses/
- Apache Foundation says it is not free: https://www.apache.org/legal/resolved#json
- Debian says it is not free: https://wiki.debian.org/qa.debian.org/jsonevil
- RedHat says it is not free: https://bugzilla.redhat.com/show_bug.cgi?id=455507
- Google says it is not free: https://wonko.com/post/jsmin-isnt-welcome-on-google-code/
