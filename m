From: "ginkogruen" <ginkogruen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-cli: re-add server
Date: Thu, 10 Sep 2026 15:32:01 +0000
Message-ID: <552347.rc3980757728@nixpkgs.nixlore.dev>
In-Reply-To: <552347.rc3898037284@nixpkgs.nixlore.dev>
References: <552347@nixpkgs.nixlore.dev> <552347.rc3898037284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552347#discussion_r3980757728
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cook-cli/package.nix b/pkgs/by-name/co/cook-cli/package.nix
> @@ -8,6 +8,10 @@
>    openssl,
>    nodejs,
>    nix-update-script,
> +  withSync ? true,
> +  withServer ? true,
> +  withImport ? true,
> +  withLSP ? true,

> No, it does not. They are almost never tested individually and someone wanting a really tiny binary can overrideAttrs buildFeatures to what they need.

Thanks for elaborating, I may have underestimated the complexity this brings and that exposing them as arguments could give off the impression that this is tested behavior.
