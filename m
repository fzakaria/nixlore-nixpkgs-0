From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocm-cli: init at 0.42.0
Date: Wed, 27 May 2026 07:52:48 +0000
Message-ID: <523457.rc3309311528@nixpkgs.nixlore.dev>
In-Reply-To: <523457.patch.c2b4997d4de8@nixpkgs.nixlore.dev>
References: <523457@nixpkgs.nixlore.dev> <523457.patch.c2b4997d4de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523457#discussion_r3309311528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocm-cli/package.nix b/pkgs/by-name/oc/ocm-cli/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/open-component-model/ocm/pkg/version.version=${finalAttrs.version}"
> +  ];
> +
> +  postInstall = ''

This needs the standard pattern to not generate the shell files when doing cross. I can copy you an example when I am not in the phone.
