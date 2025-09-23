From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backrest: 1.8.1 -> 1.9.2
Date: Tue, 23 Sep 2025 21:01:01 +0000
Message-ID: <443695.rc2373442376@nixpkgs.nixlore.dev>
In-Reply-To: <443695.rc2373436915@nixpkgs.nixlore.dev>
References: <443695@nixpkgs.nixlore.dev> <443695.rc2373436915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443695#discussion_r2373442376
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
> @@ -98,6 +98,9 @@ buildGoModule {
>      export HOME=$(pwd)
>    '';
>  
> +  # panic due to /etc/protocols on darwin
> +  doCheck = !stdenv.isDarwin;
> +

Hello, I tried it without success and mentioned in a previous message here. Should I add it to code comments too?
