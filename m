From: "Lunkentuss" <Lunkentuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfctl: init at 0.16.5
Date: Thu, 06 Nov 2025 20:18:36 +0000
Message-ID: <447549.rc2500698188@nixpkgs.nixlore.dev>
In-Reply-To: <447549.rc2487684374@nixpkgs.nixlore.dev>
References: <447549@nixpkgs.nixlore.dev> <447549.rc2487684374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447549#discussion_r2500698188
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

I updated this again according to https://github.com/NixOS/nixpkgs/pull/447549#discussion_r2499404851, which removes the custom update script: e237845b149a910f3fe83697c3b8877c0557dd8f
