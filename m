From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update patchance 1.1.0 to 1.4.0
Date: Fri, 19 Jun 2026 00:11:49 +0000
Message-ID: <533120.rc3439582246@nixpkgs.nixlore.dev>
In-Reply-To: <533120.rc3439470252@nixpkgs.nixlore.dev>
References: <533120@nixpkgs.nixlore.dev> <533120.rc3439470252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533120#discussion_r3439582246
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/patchance/package.nix b/pkgs/by-name/pa/patchance/package.nix
> @@ -1,47 +1,85 @@
> [...]
>    pname = "patchance";
> -  version = "1.1.0";
> +  version = "1.4.0";
>  
>    src = fetchurl {
> -    url = "https://github.com/Houston4444/Patchance/releases/download/v${finalAttrs.version}/Patchance-${finalAttrs.version}-source.tar.gz";
> -    hash = "sha256-wlkEKkPH2C/y7TQicIVycWbtLUdX2hICcUWi7nFN51w=";
> +    url = "https://github.com/Houston4444/Patchance/releases/download/v${version}/Patchance-${version}-source.tar.gz";

I’ll change that. Is this some part of of nixpkgs stylistic guideline? I think it causes some confusion, it’s not “final attributes”, it’s just a recursive self-reference.
