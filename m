From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sameboy: 1.0.2 -> 1.0.5, modernize, add darwin support
Date: Mon, 02 Nov 2026 20:50:44 +0000
Message-ID: <577087.rc4447578697@nixpkgs.nixlore.dev>
In-Reply-To: <577087.patch.e636df35188c@nixpkgs.nixlore.dev>
References: <577087@nixpkgs.nixlore.dev> <577087.patch.e636df35188c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577087#discussion_r4447578697
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sameboy/package.nix b/pkgs/by-name/sa/sameboy/package.nix
> @@ -2,62 +2,106 @@
> [...]
>      repo = "SameBoy";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-Sk5/Wojl9rFkTuBFSGN/W8oq8OJNrV5W3E8PdsaMll8=";
> +    hash = "sha256-sDS8cN4yF1aEKKPxEu+qqu1KIWxfRXvGF/wxtFMGsMo=";
>    };
>  
> -  enableParallelBuilding = true;
> -  # glib and wrapGAppsHook3 are needed to make the Open ROM menu work.

can we keep this comment, but move it
