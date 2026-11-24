From: "grubmeshi" <grubmeshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meshstack-cli: init at 0.10.0
Date: Tue, 24 Nov 2026 09:01:11 +0000
Message-ID: <571333.rc4677645170@nixpkgs.nixlore.dev>
In-Reply-To: <571333.rc4517779878@nixpkgs.nixlore.dev>
References: <571333@nixpkgs.nixlore.dev> <571333.rc4517779878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571333#discussion_r4677645170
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

Thanks, that makes sense. I am the only maintainer in this PR now, and the three commits that added my colleagues are dropped. They can add themselves in a follow-up PR.
