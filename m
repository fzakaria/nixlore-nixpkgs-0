From: "ZainKergaye" <ZainKergaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] quartus-prime-{standard,pro}: init
Date: Wed, 21 Oct 2026 20:08:49 +0000
Message-ID: <575988.rc4341432607@nixpkgs.nixlore.dev>
In-Reply-To: <575988.patch.e26b6bc92c89@nixpkgs.nixlore.dev>
References: <575988@nixpkgs.nixlore.dev> <575988.patch.e26b6bc92c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575988#discussion_r4341432607
X-GitHub-Login: ZainKergaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
> @@ -0,0 +1,263 @@
> [...]
> +          curlOptsList = [
> +            "--user-agent"
> +            "Alterabot/1.0"
> +          ];
> +        };
> +    };
> +
> +  meta = {

What will pop up if I search `quartus` in the official [search](https://search.nixos.org)? Will it show 4 packages? Is there a way to only allow the three variants and remove the `quartus-prime` package? I’m not finding a lot of [information](https://github.com/NixOS/nixos-search/tree/main) on what even is an entry. By just having the 3 variants, I think it removes confusion for people just wanting to use the package without looking into the source.
