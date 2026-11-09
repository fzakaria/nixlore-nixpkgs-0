From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] garage: enable on darwin, move to by-name
Date: Mon, 09 Nov 2026 12:05:29 +0000
Message-ID: <585360.rc4512517603@nixpkgs.nixlore.dev>
In-Reply-To: <585360.patch.2f19487e739a@nixpkgs.nixlore.dev>
References: <585360@nixpkgs.nixlore.dev> <585360.patch.2f19487e739a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585360#discussion_r4512517603
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/garage_2/package.nix b/pkgs/by-name/ga/garage_2/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +        installShellCompletion --cmd garage \
> +          --bash <($out/bin/garage completions bash) \
> +          --fish <($out/bin/garage completions fish) \
> +          --zsh <($out/bin/garage completions zsh)
> +      '';
> +
> +  passthru = {
> +    tests = nixosTests."garage_${lib.versions.major version}";

Could i trouble you incorporating what i messed up here: https://github.com/NixOS/nixpkgs/pull/582016#discussion_r4512327769 🙈

(Given that you're adding yourself as maintainer i hope it's a reasonable ask 😅)
