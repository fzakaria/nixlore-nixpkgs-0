From: "DSeeLP" <DSeeLP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finamp: 0.9.22-beta -> 0.9.23-beta
Date: Fri, 27 Mar 2026 06:57:31 +0000
Message-ID: <502336.rc2999331515@nixpkgs.nixlore.dev>
In-Reply-To: <502336.rc2999313624@nixpkgs.nixlore.dev>
References: <502336@nixpkgs.nixlore.dev> <502336.rc2999313624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502336#discussion_r2999331515
X-GitHub-Login: DSeeLP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finamp/package.nix b/pkgs/by-name/fi/finamp/package.nix
> @@ -1,46 +1,42 @@
> [...]
> +  version = "0.9.23-beta";
>  in
> -flutter338.buildFlutterApplication {
> +flutter341.buildFlutterApplication {
>    inherit version;
>    pname = "finamp";
>    src = fetchFromGitHub {
>      owner = "jmshrv";

Thanks, I forgot about that
