From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gopass: 1.16.0 -> 1.16.1, modernize
Date: Sun, 14 Dec 2025 17:42:42 +0000
Message-ID: <470593.rc2617356192@nixpkgs.nixlore.dev>
In-Reply-To: <470593.patch.9bffde2ba66d@nixpkgs.nixlore.dev>
References: <470593@nixpkgs.nixlore.dev> <470593.patch.9bffde2ba66d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470593#discussion_r2617356192
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gopass/summon.nix b/pkgs/tools/security/gopass/summon.nix
> @@ -1,19 +1,19 @@
> [...]
>    pname = "gopass-summon-provider";
>    version = "1.16.1";
>  
>    src = fetchFromGitHub {
>      owner = "gopasspw";
>      repo = "gopass-summon-provider";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

Here too, use `tag`.
