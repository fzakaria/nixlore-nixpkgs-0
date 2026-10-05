From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd-lsp: 2026.08.03 -> 0.2.1-2026.09.28
Date: Mon, 05 Oct 2026 07:26:17 +0000
Message-ID: <567956.rc4181594565@nixpkgs.nixlore.dev>
In-Reply-To: <567956.rc4177201919@nixpkgs.nixlore.dev>
References: <567956@nixpkgs.nixlore.dev> <567956.rc4177201919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567956#discussion_r4181594565
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemd-lsp/package.nix b/pkgs/by-name/sy/systemd-lsp/package.nix
> @@ -1,45 +1,64 @@
> [...]
> +      text = builtins.readFile ./update.bash;
> +    });
> +  };
>  
>    meta = {
>      description = "Language server implementation for systemd unit files made in Rust";
>      homepage = "https://github.com/JFryy/systemd-lsp";
> +    changelog = "https://github.com/JFryy/systemd-lsp/releases/tag/v${releaseDate}";

I previously got a review comment to avoid using `finalAttrs.src.tag`. Did the policy change? Or is it still a controversial point? https://github.com/NixOS/nixpkgs/pull/423741#discussion_r2194999365
