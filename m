From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.9.14 -> 0.4.9.15
Date: Wed, 28 Oct 2026 14:14:46 +0000
Message-ID: <580068.rc4401656508@nixpkgs.nixlore.dev>
In-Reply-To: <580068.rc4401550470@nixpkgs.nixlore.dev>
References: <580068@nixpkgs.nixlore.dev> <580068.rc4401550470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580068#discussion_r4401656508
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tor/package.nix b/pkgs/by-name/to/tor/package.nix
> @@ -46,11 +46,11 @@ in
> [...]
>    pname = "tor";
> -  version = "0.4.9.14";
> +  version = "0.4.9.15";
>  
>    src = fetchurl {
>      url = "https://dist.torproject.org/tor-${finalAttrs.version}.tar.gz";
> -    hash = "sha256-GCRJrByP9DJ42ie2mwIEDhHQPQMn222RJuQZDsYjXko=";
> +    hash = "sha256-GRH1shamgU7RQ6CLvP8cbcltLKO1Bd+aIYdggKkpY/M=";

I have to admit: I wasn't aware of this update script. 😁 

Personally, I always manually verified the signatures and then converted using `nix hash convert`.

Feel free to leave it as it is then :-)
