From: "utopiatopia" <utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Proton-Drive-CLI
Date: Wed, 16 Sep 2026 07:28:27 +0000
Message-ID: <550980.rc4023522309@nixpkgs.nixlore.dev>
In-Reply-To: <550980.patch.c81441aada8a@nixpkgs.nixlore.dev>
References: <550980@nixpkgs.nixlore.dev> <550980.patch.c81441aada8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550980#discussion_r4023522309
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +}:
> +
> +let
> +  version = "0.7.0";
> +  pname = "proton-drive";
> +  system = "linux-x64";
> +
> +  protonSource = fetchurl {

Could we fetch this from [source](https://github.com/ProtonDriveApps/sdk/tree/main/cli) instead of using the binary that Proton supplies?
