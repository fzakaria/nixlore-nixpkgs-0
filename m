From: "idkdontaskm3" <idkdontaskm3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impactor: init at 2.6.0
Date: Sat, 08 Aug 2026 20:03:46 +0000
Message-ID: <547597.rc3741503649@nixpkgs.nixlore.dev>
In-Reply-To: <547597.rc3740986150@nixpkgs.nixlore.dev>
References: <547597@nixpkgs.nixlore.dev> <547597.rc3740986150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547597#discussion_r3741503649
X-GitHub-Login: idkdontaskm3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/impactor/package.nix b/pkgs/by-name/im/impactor/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  __structuredAttrs = true;
> +  pname = "impactor";
> +  version = "2.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "claration";
> +    repo = "Impactor";
> +    rev = "v2.6.0";

Yeah, I'm working on another package right now plus I'm out in the middle of nowhere for the next few days, but I should be able to get back to all this by Wednesday, thx for the feedback tho!
