From: "MeesB-2158560" <MeesB-2158560@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] accurse: init at 0.1.0-unstable-2025-02-16
Date: Wed, 20 May 2026 14:36:21 +0000
Message-ID: <521933.rc3274805325@nixpkgs.nixlore.dev>
In-Reply-To: <521933.rc3271154240@nixpkgs.nixlore.dev>
References: <521933@nixpkgs.nixlore.dev> <521933.rc3271154240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521933#discussion_r3274805325
X-GitHub-Login: MeesB-2158560
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/accurse/package.nix b/pkgs/by-name/ac/accurse/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  makeWrapperArgs = [
> +    "--prefix PATH : ${
> +      lib.makeBinPath [
> +        librsvg
> +        xcursorgen
> +      ]
> +    }"

Good catch! I changed `makeWrapperArgs` to use proper array elements for `__structuredAttrs`.
