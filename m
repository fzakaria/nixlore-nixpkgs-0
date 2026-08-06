From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Thu, 06 Aug 2026 14:21:11 +0000
Message-ID: <471079.rc3729590553@nixpkgs.nixlore.dev>
In-Reply-To: <471079.rc3719165210@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev> <471079.rc3719165210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#discussion_r3729590553
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ark/wrapper.nix b/pkgs/by-name/ar/ark/wrapper.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +    nativeBuildInputs = [ makeWrapper ];
> +
> +    passthru = { inherit recommendedPackages; };
> +
> +    meta = ark.meta // {
> +      maintainers = with lib.maintainers; [ Th1nkK1D ];
> +      # To prevent builds on hydra

Because I think it just a wrap of another binary, which sure packages will be overridden by each user. And that's how mentioned R wrapper related package do, so I think it's fine. Why you think it should be built on hydra?
