From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] putty: 0.83 -> 0.84
Date: Fri, 29 May 2026 06:10:57 +0000
Message-ID: <524426.rc3322475715@nixpkgs.nixlore.dev>
In-Reply-To: <524426.rc3321039710@nixpkgs.nixlore.dev>
References: <524426@nixpkgs.nixlore.dev> <524426.rc3321039710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524426#discussion_r3322475715
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/putty/default.nix b/pkgs/applications/networking/remote/putty/default.nix
> @@ -12,23 +12,17 @@
> [...]
> -    hash = "sha256-cYd3wT1j0N/5H+AxYrwqBbTfyLCCdjTNYLUc79/2McY=";
> +    hash = "sha256-BgV4Yq4Zjx29IZ0MdJMIDVn2BhlLtQVsVJ40KqAbaf4=";
>    };
>  
> -  patches = [
> -    # Fix EdDSA signature verification accepting out-of-range s values
> -    # https://git.tartarus.org/?p=simon/putty.git;a=commit;h=af996b5ec27ab79bae3882071b9d6acf16044549
> -    ./eddsa-verify-check-out-of-range-s.patch

Opps, done.
