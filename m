From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-firewall-tool: add port closing option
Date: Fri, 06 Nov 2026 12:05:31 +0000
Message-ID: <583983.rc4492212059@nixpkgs.nixlore.dev>
In-Reply-To: <583983.patch.a0448d9afbfc@nixpkgs.nixlore.dev>
References: <583983@nixpkgs.nixlore.dev> <583983.patch.a0448d9afbfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583983#discussion_r4492212059
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool
> @@ -89,3 +113,4 @@ case $1 in
>      exit 1
>    ;;
>  esac
> +

Remove this line (a trailing new line is already present, this is double trailing new line)
