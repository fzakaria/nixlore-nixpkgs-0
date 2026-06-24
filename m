From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: fix missing build dependency (darwin)
Date: Wed, 24 Jun 2026 18:07:29 +0000
Message-ID: <534779.rc3469268398@nixpkgs.nixlore.dev>
In-Reply-To: <534779.patch.9a1af43091f8@nixpkgs.nixlore.dev>
References: <534779@nixpkgs.nixlore.dev> <534779.patch.9a1af43091f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534779#discussion_r3469268398
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
> @@ -28,6 +28,7 @@
>    microsoft-gsl,
>    boost,
>    ada,
> +  kdePackages,

Just add qtshadertools, upper where other Qt modules are enumerated
