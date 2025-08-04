From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradia: add passthru.updateScript, 1.7.1 -> 1.9.0
Date: Mon, 04 Aug 2025 16:21:24 +0000
Message-ID: <430765.rc2251976692@nixpkgs.nixlore.dev>
In-Reply-To: <430765.rc2251305731@nixpkgs.nixlore.dev>
References: <430765@nixpkgs.nixlore.dev> <430765.rc2251305731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430765#discussion_r2251976692
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradia/package.nix b/pkgs/by-name/gr/gradia/package.nix
> @@ -71,6 +71,8 @@ python3Packages.buildPythonApplication rec {
>  
>    makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
>  
> +  passthru.updateScript = nix-update-script { };

Yep, same thing with monophony. I think this PR is good to be merged.
