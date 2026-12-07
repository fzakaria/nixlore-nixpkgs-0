From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _9oclock: init at 0.1.2
Date: Mon, 07 Dec 2026 19:22:38 +0000
Message-ID: <598885.rc4830794480@nixpkgs.nixlore.dev>
In-Reply-To: <598885.patch.de71c14bfb9f@nixpkgs.nixlore.dev>
References: <598885@nixpkgs.nixlore.dev> <598885.patch.de71c14bfb9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598885#discussion_r4830794480
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_9/_9oclock/package.nix b/pkgs/by-name/_9/_9oclock/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    runHook preInstall
> +    install -Dm755 build/9oclock -t $out/bin
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Xeyes clone for Wayland using the side-eye emoji";
> +    homepage = "https://github.com/rcx2135/9oclock";

Add a link to the changelog (and reference the tag via `finalAttrs.src.tag`)
