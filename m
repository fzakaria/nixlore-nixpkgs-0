From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megacmd: 1.7.0 -> 2.5.2
Date: Sun, 19 Apr 2026 14:58:11 +0000
Message-ID: <503260.rc3107017066@nixpkgs.nixlore.dev>
In-Reply-To: <503260.patch.b9350f8db83c@nixpkgs.nixlore.dev>
References: <503260@nixpkgs.nixlore.dev> <503260.patch.b9350f8db83c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503260#discussion_r3107017066
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/megacmd/package.nix b/pkgs/by-name/me/megacmd/package.nix
> @@ -1,106 +1,165 @@
> [...]
> -    }
> -  );
> +  version = "2.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "meganz";
> +    repo = "MEGAcmd";
> +    tag = "${finalAttrs.version}_Linux";

Probably worth documenting why we should be using the Linux tag on MacOS (if we should be using it)?
