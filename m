From: "Lunkentuss" <Lunkentuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfctl: init at 0.16.5
Date: Mon, 03 Nov 2025 22:11:05 +0000
Message-ID: <447549.rc2487993714@nixpkgs.nixlore.dev>
In-Reply-To: <447549.rc2487684374@nixpkgs.nixlore.dev>
References: <447549@nixpkgs.nixlore.dev> <447549.rc2487684374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447549#discussion_r2487993714
X-GitHub-Login: Lunkentuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tfctl/package.nix b/pkgs/by-name/tf/tfctl/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-rA3HLO4sD8UmcebGGFxyg0zFpDHCzFHjHwMxPw8MiRU=";
> +  };
> +  vendorHash = "sha256-NhXgWuxSuurP46DBWOviFzCINJKaTb1mINRYeYcnnH8=";
> +
> +  subPackages = [ "cmd/tfctl" ];
> +  ldflags = [
> +    "-X main.BuildSHA=${finalAttrs.src.rev}"

There is also this option: [git-git](https://github.com/NixOS/nixpkgs/blob/92ad5d7fb43f730b28c194aaad97d2f170b2af79/pkgs/by-name/gi/git-get/package.nix#L24)
