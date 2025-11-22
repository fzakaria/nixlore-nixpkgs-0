From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: 14.0.0 -> 14.2.0
Date: Sat, 22 Nov 2025 14:48:14 +0000
Message-ID: <463999.rc2553171174@nixpkgs.nixlore.dev>
In-Reply-To: <463999.patch.45b4536f1c67@nixpkgs.nixlore.dev>
References: <463999@nixpkgs.nixlore.dev> <463999.patch.45b4536f1c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463999#discussion_r2553171174
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server-library/package.nix b/pkgs/by-name/te/technitium-dns-server-library/package.nix
> @@ -7,13 +7,13 @@
>  }:
>  buildDotnetModule rec {
>    pname = "technitium-dns-server-library";
> -  version = "dns-server-v14.0.0";
> +  version = "dns-server-v14.2.0";

Suggestion (non-blocking): Is the full tag name needed here? Because it might be better to split it and just have the version here like in the second package.
