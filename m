From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gopass: 1.16.0 -> 1.16.1, modernize
Date: Sun, 14 Dec 2025 17:34:00 +0000
Message-ID: <470593.rc2617351110@nixpkgs.nixlore.dev>
In-Reply-To: <470593.patch.e12dccdc36a0@nixpkgs.nixlore.dev>
References: <470593@nixpkgs.nixlore.dev> <470593.patch.e12dccdc36a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470593#discussion_r2617351110
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gopass/hibp.nix b/pkgs/tools/security/gopass/hibp.nix
> @@ -8,16 +8,16 @@
> [...]
> +  version = "1.16.1";
>  
>    src = fetchFromGitHub {
>      owner = "gopasspw";
>      repo = "gopass-hibp";
> -    rev = "v${version}";
> -    hash = "sha256-S4X2DWaktAfoqjLz7yAF5I0v+01bQbQLSgEb/105iCk=";
> +    rev = "v${finalAttrs.version}";

Here too.
