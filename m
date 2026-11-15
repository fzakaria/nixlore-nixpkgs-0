From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yardstick: init at 0.17.0
Date: Sun, 15 Nov 2026 04:32:04 +0000
Message-ID: <588454.rc4577023558@nixpkgs.nixlore.dev>
In-Reply-To: <588454.rc4577018135@nixpkgs.nixlore.dev>
References: <588454@nixpkgs.nixlore.dev> <588454.rc4577018135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588454#discussion_r4577023558
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yardstick/package.nix b/pkgs/by-name/ya/yardstick/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  subPackages = [ "cmd/yardstick" ];
> +
> +  ldflags = [
> +    "-s"
> +    "-X=main.version=${finalAttrs.version}"
> +    "-X=main.gitCommit=${finalAttrs.src.rev}"
> +    "-X=main.buildDate=1970-01-01T00:00:00Z"

nvm

https://github.com/anchore/yardstick/blob/b9422763c80b58c4a4e26cbcd6232b9b04c98373/cmd/yardstick/main.go#L19-L29
