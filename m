From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-gamble: 2.14.2 -> 2.14.4
Date: Sun, 24 May 2026 11:19:45 +0000
Message-ID: <523453.rc3294339361@nixpkgs.nixlore.dev>
In-Reply-To: <523453.rc3294308432@nixpkgs.nixlore.dev>
References: <523453@nixpkgs.nixlore.dev> <523453.rc3294308432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523453#discussion_r3294339361
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-gamble/package.nix b/pkgs/by-name/gi/git-gamble/package.nix
> @@ -21,23 +22,27 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    gitMinimal
> +    bash
> +  ];
>    preCheck = ''
> -    patchShebangs tests/editor/fake_editor.sh
> +    patchShebangs \
> +      ./tests/editor/fake_editor.sh \
> +      ./.config/git/hooks/*.sh

I'm sorry, i didn't understood (maybe because i'm tired, maybe because i'm not enough fluent in english, maybe because i'm ignorant)

I didn't understood what is the problem, neither what should i do
