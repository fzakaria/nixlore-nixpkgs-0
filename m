From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iortcw: 1.51c -> 1.51d
Date: Mon, 07 Sep 2026 12:37:55 +0000
Message-ID: <518405.rc3949793345@nixpkgs.nixlore.dev>
In-Reply-To: <518405.rc3222969084@nixpkgs.nixlore.dev>
References: <518405@nixpkgs.nixlore.dev> <518405.rc3222969084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518405#discussion_r3949793345
X-GitHub-Login: SuperSandro2000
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

Then we must set version according to our guidelines with -unstable-XXXX-XX-XX suffix instead of inventing a new release version.
