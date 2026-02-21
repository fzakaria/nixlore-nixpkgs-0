From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pipewire: 1.4.10 -> 1.6.0, pipewire and wireplumber: move to by-name, modernize
Date: Sat, 21 Feb 2026 08:42:08 +0000
Message-ID: <492490.rc2835989254@nixpkgs.nixlore.dev>
In-Reply-To: <492490.rc2833814305@nixpkgs.nixlore.dev>
References: <492490@nixpkgs.nixlore.dev> <492490.rc2833814305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492490#discussion_r2835989254
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipewire/package.nix b/pkgs/by-name/pi/pipewire/package.nix
> @@ -51,8 +51,13 @@
> [...]
>    ldacbt,
> +  libldac-dec,
> +  spandsp,
>    modemmanager,
>    libpulseaudio,
> +  enableDocs ? true,
> +  onnxruntimeSupport ? false,
> +  onnxruntime,

Do they ship a filter that can use this out of the box? Sounds like something we may want to enable?
