From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meshstack-cli: init at 0.10.0
Date: Fri, 13 Nov 2026 15:33:39 +0000
Message-ID: <571333.rc4565303617@nixpkgs.nixlore.dev>
In-Reply-To: <571333.rc4517779878@nixpkgs.nixlore.dev>
References: <571333@nixpkgs.nixlore.dev> <571333.rc4517779878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571333#discussion_r4565303617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meshstack-cli/package.nix b/pkgs/by-name/me/meshstack-cli/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    homepage = "https://github.com/meshcloud/meshstack-cli";
> +    changelog = "https://github.com/meshcloud/meshstack-cli/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [
> +      grubmeshi
> +      henryde
> +      JohannesRudolph
> +      malhussan

We don't have very strong maintainer rules, so anyone can do a PR to change or update the package and it can be merged within a few days.
