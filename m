From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulletty: 0.1.9 -> 0.2.0
Date: Thu, 13 Nov 2025 02:56:17 +0000
Message-ID: <461006.rc2521039456@nixpkgs.nixlore.dev>
In-Reply-To: <461006.rc2519891721@nixpkgs.nixlore.dev>
References: <461006@nixpkgs.nixlore.dev> <461006.rc2519891721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461006#discussion_r2521039456
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bulletty/package.nix b/pkgs/by-name/bu/bulletty/package.nix
> @@ -1,38 +1,49 @@
> [...]
> +  versionCheckProgramArg = "--version";
> +
>    passthru.updateScript = nix-update-script { };
>  
>    meta = {
> -    description = "bulletty is a feed reader for the terminal";
> -    homepage = "https://bulletty.croci.dev/";
> +    description = "TUI RSS/ATOM feed reader that lets you decide where to store your data";

You're right, https://github.com/NixOS/nixpkgs/blob/9b4e3efe3a1a82b9408d75cbd24c830b3300cc25/pkgs/README.md?plain=1#L492-L500
