From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sg-323: add build options
Date: Fri, 30 Jan 2026 09:15:04 +0000
Message-ID: <485228.rc2745339816@nixpkgs.nixlore.dev>
In-Reply-To: <485228.patch.03f3264d9710@nixpkgs.nixlore.dev>
References: <485228@nixpkgs.nixlore.dev> <485228.patch.03f3264d9710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485228#discussion_r2745339816
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
> @@ -15,8 +16,19 @@
>    libXinerama,
>    libXrandr,
>    libXtst,
> +
> +  buildVST3 ? true,
> +  buildLV2 ? true,
> +  buildCLAP ? true,

Shouldn't there be a build option for the AU as well?
