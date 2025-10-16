From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: 1.3.0 -> 1.4.1
Date: Thu, 16 Oct 2025 07:34:12 +0000
Message-ID: <452425.rc2434881684@nixpkgs.nixlore.dev>
In-Reply-To: <452425.rc2434448118@nixpkgs.nixlore.dev>
References: <452425@nixpkgs.nixlore.dev> <452425.rc2434448118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452425#discussion_r2434881684
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
> @@ -18,21 +18,21 @@
> [...]
> +  version = "1.4.0";
>  
>    src = fetchFromGitHub {
>      owner = "element-hq";
>      repo = "matrix-authentication-service";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-iwQ+ItcpjShEyRi3RI0IuXXmlfzamGFHrdZpp7wBBis=";
> +    hash = "sha256-iN0+IX04RCOJ2CF2y7CJjQFel6B1NpMuzY/XOiBs9ec=sha256-iN0+IX04RCOJ2CF2y7CJjQFel6B1NpMuzY/XOiBs9ec=";

I don't know how that happened, sorry about that. The build wasn't failing so apparantly the duplicate was just being ignored.
