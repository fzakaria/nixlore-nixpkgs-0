From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pelican-panel: 1.0.0-rc.3 -> 1.0.0-rc.4 & nixos/pelican: disable update feature
Date: Thu, 19 Nov 2026 22:41:09 +0000
Message-ID: <590581.rc4636080085@nixpkgs.nixlore.dev>
In-Reply-To: <590581.patch.fd042c74e3c2@nixpkgs.nixlore.dev>
References: <590581@nixpkgs.nixlore.dev> <590581.patch.fd042c74e3c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590581#discussion_r4636080085
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pelican-panel/package.nix b/pkgs/by-name/pe/pelican-panel/package.nix
> @@ -10,18 +10,19 @@
>    yarnConfigHook,
>    nix-update-script,
>    dataDir ? "/var/lib/pelican-panel",
> +  makeWrapper,

this isn't used for anything...?
