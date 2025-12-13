From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chkbit: init at 6.5.0
Date: Sat, 13 Dec 2025 23:39:23 +0000
Message-ID: <470557.rc2616596789@nixpkgs.nixlore.dev>
In-Reply-To: <470557.rc2616580090@nixpkgs.nixlore.dev>
References: <470557@nixpkgs.nixlore.dev> <470557.rc2616580090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470557#discussion_r2616596789
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chkbit/package.nix b/pkgs/by-name/ch/chkbit/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.appVersion=${finalAttrs.version}"
> +  ];
> +
> +  doCheck = false;
> +

Yes. Added versionCheckHook.
