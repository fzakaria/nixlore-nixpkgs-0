From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradia: add passthru.updateScript, 1.7.1 -> 1.9.0
Date: Mon, 04 Aug 2025 12:17:16 +0000
Message-ID: <430765.rc2251305731@nixpkgs.nixlore.dev>
In-Reply-To: <430765.patch.e63f7497a741@nixpkgs.nixlore.dev>
References: <430765@nixpkgs.nixlore.dev> <430765.patch.e63f7497a741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430765#discussion_r2251305731
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradia/package.nix b/pkgs/by-name/gr/gradia/package.nix
> @@ -71,6 +71,8 @@ python3Packages.buildPythonApplication rec {
>  
>    makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
>  
> +  passthru.updateScript = nix-update-script { };

the wiki states that if nothing is specified, [nixpkgs-update](https://github.com/nix-community/nixpkgs-update) is used automatically, what is then the advantage of [nix-update](https://github.com/Mic92/nix-update)? (Just a question, I have no experience with it)
