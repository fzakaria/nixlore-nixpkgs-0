From: "id3v1669" <id3v1669@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayshot: install Nushell completion and add maintainer
Date: Thu, 10 Dec 2026 11:28:09 +0000
Message-ID: <600200.rc4871555017@nixpkgs.nixlore.dev>
In-Reply-To: <600200.patch.a884ab3014e1@nixpkgs.nixlore.dev>
References: <600200@nixpkgs.nixlore.dev> <600200.patch.a884ab3014e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600200#discussion_r4871555017
X-GitHub-Login: id3v1669
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210112809.FYpdLjr3bL8ktaT4bD9XkMo0Drt11qjMVYKgYO2MVjw@z>

> diff --git a/pkgs/by-name/wa/wayshot/package.nix b/pkgs/by-name/wa/wayshot/package.nix
> @@ -63,7 +63,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      installShellCompletion --cmd wayshot \
>        --bash <($out/bin/wayshot --completions bash) \
>        --fish <($out/bin/wayshot --completions fish) \
> -      --zsh <($out/bin/wayshot --completions zsh)
> +      --zsh <($out/bin/wayshot --completions zsh) \
> +      --nushell <($out/bin/wayshot --completions nushell)

I also found my old mistake, could you also add running completions only if `completionsSupport` is `true`.  Your commit would be great for that change. After that approved.
