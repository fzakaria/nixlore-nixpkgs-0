From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.7.12 -> 2.8.0
Date: Fri, 30 Oct 2026 08:42:42 +0000
Message-ID: <577117.rc4421860976@nixpkgs.nixlore.dev>
In-Reply-To: <577117.rc4401827574@nixpkgs.nixlore.dev>
References: <577117@nixpkgs.nixlore.dev> <577117.rc4401827574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577117#discussion_r4421860976
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
> @@ -25,52 +23,36 @@
>    zlib,
>  
>    withKeePassBrowser ? true,
> -  withKeePassBrowserPasskeys ? true,
> +  withKeePassDocs ? true,
>    withKeePassFDOSecrets ? stdenv.hostPlatform.isLinux,
> -  withKeePassKeeShare ? true,
> +  withKeePassMinimal ? false,

I added assertions for all three features with the minimal flag at the same time, along with the features defaulting to off, when minimal mode is enabled.
