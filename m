From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-firewall-tool: add port closing option
Date: Fri, 06 Nov 2026 12:06:24 +0000
Message-ID: <583983.rc4492218993@nixpkgs.nixlore.dev>
In-Reply-To: <583983.patch.a0448d9afbfc@nixpkgs.nixlore.dev>
References: <583983@nixpkgs.nixlore.dev> <583983.patch.a0448d9afbfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583983#discussion_r4492218993
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool
> @@ -32,6 +32,12 @@ Open UDP port:
>  Show all firewall rules:
>    nixos-firewall-tool show
>  
> +Close TCP port:

Please move this to be immediately following open (same applies to the implementation and manpage).
