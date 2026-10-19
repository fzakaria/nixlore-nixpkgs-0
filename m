From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fceux: 2.6.6-unstable-2026-05-30 -> 2.7.0
Date: Mon, 19 Oct 2026 17:45:16 +0000
Message-ID: <572743.rc4316963710@nixpkgs.nixlore.dev>
In-Reply-To: <572743.rc4247438154@nixpkgs.nixlore.dev>
References: <572743@nixpkgs.nixlore.dev> <572743.rc4247438154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572743#discussion_r4316963710
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fceux/package.nix b/pkgs/by-name/fc/fceux/package.nix
> @@ -31,13 +31,13 @@ assert lib.elem ___qtVersion [
> [...]
> +  version = "2.7.0";
>  
>    src = fetchFromGitHub {
>      owner = "TASEmulators";
>      repo = "fceux";
> -    rev = "a62b868e9247c4aafd66f597cdfa8d2609704087";
> -    hash = "sha256-nwlBRlIMUoLJO4T6Grle2AJYTpHt+as/cBMBegsL748=";
> +    rev = "fceux-${finalAttrs.version}";

Good enough argument, dropping this request
