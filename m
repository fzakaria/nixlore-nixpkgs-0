From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests/cosmic: move core logic into a dedicated script
Date: Wed, 10 Jun 2026 04:08:18 +0000
Message-ID: <519448.rc3385428895@nixpkgs.nixlore.dev>
In-Reply-To: <519448.rc3385416879@nixpkgs.nixlore.dev>
References: <519448@nixpkgs.nixlore.dev> <519448.rc3385416879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519448#discussion_r3385428895
X-GitHub-Login: thefossguy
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

No problem. But I hope you don't mind if I do it in a follow-up PR.
