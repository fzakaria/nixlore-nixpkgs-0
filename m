From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waves: init at 0.1.41
Date: Thu, 12 Feb 2026 06:48:03 +0000
Message-ID: <489484.rc2797052019@nixpkgs.nixlore.dev>
In-Reply-To: <489484.patch.43a71f8f3e97@nixpkgs.nixlore.dev>
References: <489484@nixpkgs.nixlore.dev> <489484.patch.43a71f8f3e97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489484#discussion_r2797052019
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waves/package.nix b/pkgs/by-name/wa/waves/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${finalAttrs.version}"
> +  ];
> +
> +  doCheck = true;
> +

could you add `versionCheckHook` ?

thanks! https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/versionCheckHook.section.md
