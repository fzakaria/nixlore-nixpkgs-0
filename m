From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] toml11: 3.7.1 -> 4.4.0
Date: Sat, 13 Sep 2025 19:33:34 +0000
Message-ID: <442682.rc2346915184@nixpkgs.nixlore.dev>
In-Reply-To: <442682.rc2346901048@nixpkgs.nixlore.dev>
References: <442682@nixpkgs.nixlore.dev> <442682.rc2346901048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442682#discussion_r2346915184
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toml11/package.nix b/pkgs/by-name/to/toml11/package.nix
> @@ -7,18 +7,23 @@
> [...]
>    pname = "toml11";
> -  version = "3.7.1";
> +  version = "4.4.0";
>  
>    src = fetchFromGitHub {
>      owner = "ToruNiina";
>      repo = "toml11";
>      rev = "v${finalAttrs.version}";

I have accepted this suggestion but does this make a meaningful difference? This was not directly changed by this PR (the `rev` part)
