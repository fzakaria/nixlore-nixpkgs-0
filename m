From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfctl: init at 0.16.5
Date: Mon, 03 Nov 2025 19:56:27 +0000
Message-ID: <447549.rc2487684374@nixpkgs.nixlore.dev>
In-Reply-To: <447549.patch.483f6dc0d811@nixpkgs.nixlore.dev>
References: <447549@nixpkgs.nixlore.dev> <447549.patch.483f6dc0d811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447549#discussion_r2487684374
X-GitHub-Login: SuperSandro2000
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

This is not the real rev but rev/tags/v0.15.1 I think
