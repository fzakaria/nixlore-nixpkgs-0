From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Thu, 17 Jul 2025 09:19:23 +0000
Message-ID: <425831.rc2212810200@nixpkgs.nixlore.dev>
In-Reply-To: <425831.rc2211391742@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev> <425831.rc2211391742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2212810200
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -1,51 +1,41 @@
> [...]
> +- Built on platform:
>    - [ ] x86_64-linux
>    - [ ] aarch64-linux
>    - [ ] x86_64-darwin
>    - [ ] aarch64-darwin
> -- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
> -  - [ ] `sandbox = relaxed`
> -  - [ ] `sandbox = true`

I think just removing the sandbox section is fine. @emilazy [suggested](https://github.com/NixOS/nixpkgs/pull/425516#issuecomment-3079377835) the same independently as well.
