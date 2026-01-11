From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ego: 1.1.7 -> 1.2.0
Date: Sun, 11 Jan 2026 12:10:46 +0000
Message-ID: <478036.rc2679487914@nixpkgs.nixlore.dev>
In-Reply-To: <478036.patch.b66f8d283d97@nixpkgs.nixlore.dev>
References: <478036@nixpkgs.nixlore.dev> <478036.patch.b66f8d283d97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478036#discussion_r2679487914
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eg/ego/package.nix b/pkgs/by-name/eg/ego/package.nix
> @@ -5,28 +5,33 @@
> [...]
> -  cargoHash = "sha256-GwWDH3np/YKUx7BLmKxUui2CXLYbHjivWC1av9jaccA=";
> +  cargoHash = "sha256-MmcZrjjNvc3C/RRMCQsuaJT4sf+gTAaxVDtKGHjKqc8=";
>  
> -  # requires access to /root
>    checkFlags = [
> +    # requires access to /root
>      "--skip tests::test_check_user_homedir"
> +    "--skip tests::test_x11_error"

Is the `test_x11_error` also caused by not having access to /root or is there a different reason?
