From: "otakutyrant" <otakutyrant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayshot: install Nushell completion and add maintainer
Date: Thu, 10 Dec 2026 11:31:11 +0000
Message-ID: <600200.rc4871589936@nixpkgs.nixlore.dev>
In-Reply-To: <600200.rc4871555017@nixpkgs.nixlore.dev>
References: <600200@nixpkgs.nixlore.dev> <600200.rc4871555017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600200#discussion_r4871589936
X-GitHub-Login: otakutyrant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210113111.3Kg20OIZxroTNdLFMAwMzEsuk81EBg1p3UmKnlE3rz4@z>

> diff --git a/pkgs/by-name/wa/wayshot/package.nix b/pkgs/by-name/wa/wayshot/package.nix
> @@ -63,7 +63,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      installShellCompletion --cmd wayshot \
>        --bash <($out/bin/wayshot --completions bash) \
>        --fish <($out/bin/wayshot --completions fish) \
> -      --zsh <($out/bin/wayshot --completions zsh)
> +      --zsh <($out/bin/wayshot --completions zsh) \
> +      --nushell <($out/bin/wayshot --completions nushell)

Okay.
