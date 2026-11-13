From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea-cli: init at 2.0.0
Date: Fri, 13 Nov 2026 11:44:26 +0000
Message-ID: <586962.rc4562858475@nixpkgs.nixlore.dev>
In-Reply-To: <586962.rc4560719463@nixpkgs.nixlore.dev>
References: <586962@nixpkgs.nixlore.dev> <586962.rc4560719463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586962#discussion_r4562858475
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitea-cli/package.nix b/pkgs/by-name/gi/gitea-cli/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  vendorHash = "sha256-xj93kLq4uEuMymf/sdmZOz/pjfWAXbxnu9K2Xpis8PU=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  ldflags = [
> +    "-X gitea.dev/cli/internal/version.Version=${finalAttrs.version}"
> +    "-X gitea.dev/cli/internal/version.Tags=nixpkgs"

Taken from the `tea`

https://github.com/NixOS/nixpkgs/blob/b8ae7a8853d52762108000335a2efd9f1b8387b4/pkgs/by-name/te/tea/package.nix#L29
