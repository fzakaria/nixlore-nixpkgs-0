From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic: use -static-pie rather than -static
Date: Sun, 15 Mar 2026 18:44:48 +0000
Message-ID: <500172.rc2937151173@nixpkgs.nixlore.dev>
In-Reply-To: <500172.patch.efd484008151@nixpkgs.nixlore.dev>
References: <500172@nixpkgs.nixlore.dev> <500172.patch.efd484008151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500172#discussion_r2937151173
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-flags.sh b/pkgs/build-support/cc-wrapper/add-flags.sh
> @@ -8,6 +8,7 @@ var_templates_list=(
>      NIX_CFLAGS_COMPILE
>      NIX_CFLAGS_COMPILE_BEFORE
>      NIX_CFLAGS_LINK
> +    NIX_CFLAGS_LINK_BEFORE

- [ ] Document existing NIX_CFLAGS_COMPILE_BEFORE
- [ ] Document this
