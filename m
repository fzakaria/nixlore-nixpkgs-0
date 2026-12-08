From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zita-lv2: init at 0-unstable-2026-11-27
Date: Tue, 08 Dec 2026 20:02:57 +0000
Message-ID: <595769.rc4846925689@nixpkgs.nixlore.dev>
In-Reply-To: <595769.rc4845444426@nixpkgs.nixlore.dev>
References: <595769@nixpkgs.nixlore.dev> <595769.rc4845444426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595769#discussion_r4846925689
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zita-lv2/package.nix b/pkgs/by-name/zi/zita-lv2/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  # Upstream only ships an unversioned tarball; see passthru note below.
> +  version = "0-unstable-2026-11-27";
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchzip {
> +    url = "https://kokkinizita.linuxaudio.org/linuxaudio/downloads/zita-lv2-source.tar.xz";

here you go https://web.archive.org/web/20261208200224/https://kokkinizita.linuxaudio.org/linuxaudio/downloads/zita-lv2-bin.tar.xz
