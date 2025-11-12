From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulletty: 0.1.9 -> 0.2.0
Date: Wed, 12 Nov 2025 21:36:13 +0000
Message-ID: <461006.rc2519891721@nixpkgs.nixlore.dev>
In-Reply-To: <461006.patch.2194385ba9d8@nixpkgs.nixlore.dev>
References: <461006@nixpkgs.nixlore.dev> <461006.patch.2194385ba9d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461006#discussion_r2519891721
X-GitHub-Login: FKouhai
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

non blocking for merge, I kinda prefer the previous description since its impersonal
