From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea-cli: init at 2.0.0
Date: Fri, 13 Nov 2026 05:08:51 +0000
Message-ID: <586962.rc4559877816@nixpkgs.nixlore.dev>
In-Reply-To: <586962.patch.87ac0e7e4d98@nixpkgs.nixlore.dev>
References: <586962@nixpkgs.nixlore.dev> <586962.patch.87ac0e7e4d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586962#discussion_r4559877816
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitea-cli/package.nix b/pkgs/by-name/gi/gitea-cli/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  vendorHash = "sha256-xj93kLq4uEuMymf/sdmZOz/pjfWAXbxnu9K2Xpis8PU=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

I think we can remove these two lines. See this thread:

https://discourse.nixos.org/t/why-do-so-many-go-packages-use-s-w-in-their-ldflags-it-breaks-dontfixup-dontstrip/36843
