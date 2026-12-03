From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: fix build on i686
Date: Thu, 03 Dec 2026 18:27:59 +0000
Message-ID: <597158.rc4789472946@nixpkgs.nixlore.dev>
In-Reply-To: <597158.rc4789458457@nixpkgs.nixlore.dev>
References: <597158@nixpkgs.nixlore.dev> <597158.rc4789458457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597158#discussion_r4789472946
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -301,7 +301,7 @@ let
>        XDP_SOCKETS = yes;
>        XDP_SOCKETS_DIAG = yes;
>        WAN = yes;
> -      TCP_AO = whenAtLeast "6.7" yes;
> +      TCP_AO = whenAtLeast "6.7" (option yes);

I tried that, but it looks unwieldy. How do you suggest I should format that?
