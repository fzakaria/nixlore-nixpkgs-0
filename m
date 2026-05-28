From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] putty: 0.83 -> 0.84
Date: Thu, 28 May 2026 22:34:56 +0000
Message-ID: <524426.rc3321039710@nixpkgs.nixlore.dev>
In-Reply-To: <524426.patch.4ea6010b3917@nixpkgs.nixlore.dev>
References: <524426@nixpkgs.nixlore.dev> <524426.patch.4ea6010b3917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524426#discussion_r3321039710
X-GitHub-Login: LeSuisse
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

Could you please also remove the patch itself?
