From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: add socat and bubblewrap to enable sandboxing
Date: Mon, 12 Jan 2026 07:13:43 +0000
Message-ID: <478676.rc2681094243@nixpkgs.nixlore.dev>
In-Reply-To: <478676.patch.972e6ce7adf3@nixpkgs.nixlore.dev>
References: <478676@nixpkgs.nixlore.dev> <478676.patch.972e6ce7adf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478676#discussion_r2681094243
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -34,7 +39,14 @@ buildNpmPackage (finalAttrs: {
>    postInstall = ''
>      wrapProgram $out/bin/claude \
>        --set DISABLE_AUTOUPDATER 1 \
> -      --unset DEV
> +      --unset DEV \
> +      --unset DEV \

duplicate line - please remove
