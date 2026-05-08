From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.license: add JSON, vimPlugins.barbar-nvim: set license
Date: Fri, 08 May 2026 14:04:01 +0000
Message-ID: <518023.rc3209176320@nixpkgs.nixlore.dev>
In-Reply-To: <518023.rc3209159005@nixpkgs.nixlore.dev>
References: <518023@nixpkgs.nixlore.dev> <518023.rc3209159005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518023#discussion_r3209176320
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/licenses.nix b/lib/licenses/licenses.nix
> @@ -869,6 +869,7 @@ lib.mapAttrs mkLicense (
>        spdxId = "JSON";
>        fullName = "JSON License";
>        free = false;
> +      redistributable = false;

oh, yes, right, redistributable default to free, thanks
