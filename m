From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchNextcloudApp: add sha512
Date: Wed, 27 Aug 2025 17:46:24 +0000
Message-ID: <435930.rc2304859251@nixpkgs.nixlore.dev>
In-Reply-To: <435930.rc2304801307@nixpkgs.nixlore.dev>
References: <435930@nixpkgs.nixlore.dev> <435930.rc2304801307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435930#discussion_r2304859251
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
> @@ -6,44 +6,46 @@
> [...]
> +  url ? null,
>    hash ? "",
>    sha256 ? "",
> +  sha512 ? "",
>    appName ? null,
>    appVersion ? null,
> -  license,
> +  license ? null,

Reverted.
