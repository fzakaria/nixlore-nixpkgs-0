From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix_2_29: drop
Date: Mon, 22 Sep 2025 21:08:26 +0000
Message-ID: <445335.rc2370310276@nixpkgs.nixlore.dev>
In-Reply-To: <445335.patch.713d48c1db8a@nixpkgs.nixlore.dev>
References: <445335@nixpkgs.nixlore.dev> <445335.patch.713d48c1db8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445335#discussion_r2370310276
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -209,11 +195,13 @@ lib.makeExtensible (
> [...]
> -        nix_2_26 = throw "nix_2_26 has been removed. use nix_2_28.";
> -        nix_2_27 = throw "nix_2_27 has been removed. use nix_2_28.";
> -        nix_2_25 = throw "nix_2_25 has been removed. use nix_2_28.";
> +        nixComponents_2_27 = throw "nixComponents_2_27 has been removed. use nixComponents_2_31.";
> +        nixComponents_2_29 = throw "nixComponents_2_27 has been removed. use nixComponents_2_31.";
> +        nix_2_24 = throw "nix_2_24 has been removed. use nix_2_31.";
> +        nix_2_26 = throw "nix_2_26 has been removed. use nix_2_31.";
> +        nix_2_27 = throw "nix_2_27 has been removed. use nix_2_31.";

intentionally changed this to 2.31 because this is what we have in staging-next as the new default.
