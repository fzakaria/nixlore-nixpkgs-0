From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostunnel: 1.10.0 -> 1.11.2
Date: Sun, 16 Aug 2026 14:33:45 +0000
Message-ID: <550839.rc3791982015@nixpkgs.nixlore.dev>
In-Reply-To: <550839.rc3791747181@nixpkgs.nixlore.dev>
References: <550839@nixpkgs.nixlore.dev> <550839.rc3791747181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550839#discussion_r3791982015
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostunnel/package.nix b/pkgs/by-name/gh/ghostunnel/package.nix
> @@ -7,29 +7,29 @@
> [...]
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-BntQCauAgnaiNn31nrVEsHFvQv7zK6D0z/rInbCVTr0=";
> +    hash = "sha256-FZwWyX4sfsbzjAOCf69WDsCbgqOgLfaSWpxK+1BUoMU=";
>    };
>  
> -  patches = [
> -    # upstream left an untidied go.mod/go.sum in v1.10.0
> -    ./pkg-errors.patch

Of course, good catch
