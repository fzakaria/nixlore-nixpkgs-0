From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] xtb/Grimme updates
Date: Fri, 13 Nov 2026 11:56:31 +0000
Message-ID: <585531.rc4562964803@nixpkgs.nixlore.dev>
In-Reply-To: <585531.rc4550151513@nixpkgs.nixlore.dev>
References: <585531@nixpkgs.nixlore.dev> <585531.rc4550151513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531#discussion_r4562964803
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libxc/package.nix b/pkgs/by-name/li/libxc/package.nix
> @@ -6,13 +6,16 @@
> [...]
> +  python3,
>    version ? "6.2.2",
>  }:
>  
>  let
>    versionHashes = {
>      "6.2.2" = "sha256-JYhuyW95I7Q0edLIe7H//+ej5vh6MdAGxXjmNxDMuhQ=";
>      "7.0.0" = "sha256-mGyGtKDurOrSS0AYrtwhF62pJGPBLbPPNBgFV7fyyug=";

Dropped the 7.* version except 7.1.2
