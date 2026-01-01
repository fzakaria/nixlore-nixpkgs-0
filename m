From: "kirksw" <kirksw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] proton-pass-cli: init at 1.3.2
Date: Thu, 01 Jan 2026 05:12:19 +0000
Message-ID: <475464.rc2656094076@nixpkgs.nixlore.dev>
In-Reply-To: <475464.rc2656023241@nixpkgs.nixlore.dev>
References: <475464@nixpkgs.nixlore.dev> <475464.rc2656023241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475464#discussion_r2656094076
X-GitHub-Login: kirksw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  jq,
> +  curl,
> +  testers,
> +}:
> +
> +let
> +  versions = lib.importJSON ./versions.json;
> +  arch =

Thanks, didn't know these parsed values existed! Also improved the validation handling
