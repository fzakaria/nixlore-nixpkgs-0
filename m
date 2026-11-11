From: "grubmeshi" <grubmeshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meshstack-cli: init at 0.10.0
Date: Wed, 11 Nov 2026 20:32:32 +0000
Message-ID: <571333.rc4542954043@nixpkgs.nixlore.dev>
In-Reply-To: <571333.rc4517779878@nixpkgs.nixlore.dev>
References: <571333@nixpkgs.nixlore.dev> <571333.rc4517779878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571333#discussion_r4542954043
X-GitHub-Login: grubmeshi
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

@SuperSandro2000 Is a a follow up PR from my colleagues adding themselves ok or shall I ask them to leave a comment that they approve being added here? Just want to stay resilient that if I get hit by a bus, someone else is able to maintain the pkg here.
