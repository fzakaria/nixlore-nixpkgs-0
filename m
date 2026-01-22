From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geminicommit: 0.6.1 -> 0.7.0
Date: Thu, 22 Jan 2026 21:46:36 +0000
Message-ID: <482569.rc2718755515@nixpkgs.nixlore.dev>
In-Reply-To: <482569.patch.dbe9f4b93510@nixpkgs.nixlore.dev>
References: <482569@nixpkgs.nixlore.dev> <482569.patch.dbe9f4b93510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482569#discussion_r2718755515
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geminicommit/package.nix b/pkgs/by-name/ge/geminicommit/package.nix
> @@ -29,8 +29,8 @@ buildGoModule (finalAttrs: {
>        cmd = finalAttrs.meta.mainProgram;
>        goDefaultCmd = finalAttrs.pname;
>      in
> -    # The official github released binary is renamed since v0.6.1,
> -    # see: https://github.com/tfkhdyt/geminicommit/releases/tag/v0.6.1
> +    # The official github released binary is renamed since v0.7.0,
> +    # see: https://github.com/tfkhdyt/geminicommit/releases/tag/v0.7.0

Drop this change.
