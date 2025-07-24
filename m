From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tev: 1.29 -> 2.3.1
Date: Thu, 24 Jul 2025 11:26:34 +0000
Message-ID: <427809.rc2228242044@nixpkgs.nixlore.dev>
In-Reply-To: <427809@nixpkgs.nixlore.dev>
References: <427809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427809#discussion_r2228242044
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tev/package.nix b/pkgs/by-name/te/tev/package.nix
> @@ -1,82 +1,100 @@
> [...]
>      repo = "tev";
>      rev = "v${version}";
>      fetchSubmodules = true;
> -    hash = "sha256-ke1T5nOrDoJilpfshAIAFWw/640Gm5OaxZ+ZakCevTs=";
> +    hash = "sha256-cm72UxtDJACjKe7Mj2dbiQiTvRPCJT/siN7bgfDXpnk=";
>    };
>  
> +  pname = "tev";

There was no reason to move it here
