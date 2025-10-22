From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.11.2, nixos/bentopdf: init
Date: Wed, 22 Oct 2025 07:56:57 +0000
Message-ID: <454213.rc2450781421@nixpkgs.nixlore.dev>
In-Reply-To: <454213.rc2450664384@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev> <454213.rc2450664384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213#discussion_r2450781421
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bentopdf/package.nix b/pkgs/by-name/be/bentopdf/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    # The "simple" variant contains the same functionality,
> +    # but without any branding/marketing.
> +    simple =

> I guess the author of bentopdf might not like it (That we make the explicit option to remove the brand). That's why i prefer the implicit/tricky way of using a example.

I don't actually think that's an issue - they pretty explicitly give instructions for how to do so right [in the README](https://github.com/alam00000/bentopdf?tab=readme-ov-file#-simple-mode-for-internal-use). But maybe @alam00000 can weigh in on this?
