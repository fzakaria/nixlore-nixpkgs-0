From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim-atlas: unstable-2023-09-22 -> 0.14.12
Date: Thu, 13 Aug 2026 17:56:00 +0000
Message-ID: <551824.rc3777826842@nixpkgs.nixlore.dev>
In-Reply-To: <551824.patch.b16c8c213f76@nixpkgs.nixlore.dev>
References: <551824@nixpkgs.nixlore.dev> <551824.patch.b16c8c213f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551824#discussion_r3777826842
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nim-atlas/package.nix b/pkgs/by-name/ni/nim-atlas/package.nix
> @@ -5,20 +5,30 @@
> [...]
> -    version = "unstable-2023-09-22";
> +    version = "0.14.12";
>      src = fetchFromGitHub {
>        owner = "nim-lang";
>        repo = "atlas";
> -      rev = "ab22f997c22a644924c1a9b920f8ce207da9b77f";
> -      hash = "sha256-TsZ8TriVuKEY9/mV6KR89eFOgYrgTqXmyv/vKu362GU=";
> +      rev = "473e7f9b4c5b19219cfc69e8101c9466fc818ca4";

can we use tags instead?
