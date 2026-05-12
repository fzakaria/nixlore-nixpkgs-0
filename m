From: "rjpcasalino" <rjpcasalino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iortcw: 1.51c -> 1.51d
Date: Tue, 12 May 2026 00:34:50 +0000
Message-ID: <518405.rc3222969084@nixpkgs.nixlore.dev>
In-Reply-To: <518405.patch.9f423a6bda4b@nixpkgs.nixlore.dev>
References: <518405@nixpkgs.nixlore.dev> <518405.patch.9f423a6bda4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518405#discussion_r3222969084
X-GitHub-Login: rjpcasalino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/iortcw_sp/package.nix b/pkgs/by-name/io/iortcw_sp/package.nix
> @@ -4,30 +4,38 @@
> [...]
> +  version = "1.51d";
>  
>    src = fetchFromGitHub {
>      owner = "iortcw";
>      repo = "iortcw";
> -    tag = finalAttrs.version;
> -    hash = "sha256-3F8JAEuPydufXqeOGwYCX0M8pEVRyFZAu2TUFxZ+vDw=";
> +    rev = "438e7d413b5f7277187c35b032eb0ef9093ae778";

pulls latest commit. `1.51c` is the official release (since 2019). I personally liked waiting for the release but I guess I'm ok pulling in latest  I guess?
