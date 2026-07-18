From: "jonocodes" <jonocodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coolify-cli: init at 1.4.0
Date: Sat, 18 Jul 2026 17:03:09 +0000
Message-ID: <500295.rc3608795757@nixpkgs.nixlore.dev>
In-Reply-To: <500295.rc3599958318@nixpkgs.nixlore.dev>
References: <500295@nixpkgs.nixlore.dev> <500295.rc3599958318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500295#discussion_r3608795757
X-GitHub-Login: jonocodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coolify-cli/package.nix b/pkgs/by-name/co/coolify-cli/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  env.CGO_ENABLED = 0;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/coollabsio/coolify-cli/internal/version.version=${finalAttrs.version}"
> +  ];
> +

Feedback addressed. Thanks.
