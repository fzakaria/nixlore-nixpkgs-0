From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pipewire: 1.4.10 -> 1.6.0, pipewire and wireplumber: move to by-name, modernize
Date: Fri, 20 Feb 2026 15:41:33 +0000
Message-ID: <492490.rc2833831660@nixpkgs.nixlore.dev>
In-Reply-To: <492490.rc2833813556@nixpkgs.nixlore.dev>
References: <492490@nixpkgs.nixlore.dev> <492490.rc2833813556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492490#discussion_r2833831660
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipewire/package.nix b/pkgs/by-name/pi/pipewire/package.nix
> @@ -51,8 +51,13 @@
>    fdk_aac,
>    libopus,
>    ldacbt,
> +  libldac-dec,
> +  spandsp,
>    modemmanager,
>    libpulseaudio,
> +  enableDocs ? true,

Just for consistency with other derivations, some people may want to disable docs
