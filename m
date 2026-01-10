From: "Nadim147c" <Nadim147c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svu: add shell completions
Date: Sat, 10 Jan 2026 11:29:22 +0000
Message-ID: <478490.rc2678580148@nixpkgs.nixlore.dev>
In-Reply-To: <478490.rc2678175450@nixpkgs.nixlore.dev>
References: <478490@nixpkgs.nixlore.dev> <478490.rc2678175450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478490#discussion_r2678580148
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svu/package.nix b/pkgs/by-name/sv/svu/package.nix
> @@ -31,6 +32,14 @@ buildGoModule rec {
>      rm internal/git/git_test.go
>    '';
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''

Sorry, I forgot about this. Updated!
