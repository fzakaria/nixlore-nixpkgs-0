From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zita-lv2: init at 0-unstable-2026-11-27
Date: Tue, 08 Dec 2026 21:07:40 +0000
Message-ID: <595769.rc4847744063@nixpkgs.nixlore.dev>
In-Reply-To: <595769.rc4845444426@nixpkgs.nixlore.dev>
References: <595769@nixpkgs.nixlore.dev> <595769.rc4845444426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595769#discussion_r4847744063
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

If it is not yet archived, there is a "Save page now" function on the Wayback Machine homepage. After pasting the URL there and clicking a few buttons I got this URL https://web.archive.org/web/20261208210713/https://kokkinizita.linuxaudio.org/linuxaudio/downloads/zita-lv2-source.tar.xz
