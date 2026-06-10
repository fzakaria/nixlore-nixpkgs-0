From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests/cosmic: move core logic into a dedicated script
Date: Wed, 10 Jun 2026 04:05:19 +0000
Message-ID: <519448.rc3385416879@nixpkgs.nixlore.dev>
In-Reply-To: <519448.patch.0ef60272654c@nixpkgs.nixlore.dev>
References: <519448@nixpkgs.nixlore.dev> <519448.patch.0ef60272654c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519448#discussion_r3385416879
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/empty-pdf/package.nix b/pkgs/by-name/em/empty-pdf/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    mv empty.pdf $out
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "An empty PDF file intended to be used for testing.";
> +    maintainers = with lib.maintainers; [ thefossguy ];

Since I was the one that suggested this, feel free to put me on if you want a second maintainer, not that I suspect this will need a ton of maintenance.
