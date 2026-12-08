From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zita-lv2: init at 0-unstable-2026-11-27
Date: Tue, 08 Dec 2026 21:01:25 +0000
Message-ID: <595769.rc4847671521@nixpkgs.nixlore.dev>
In-Reply-To: <595769.rc4845444426@nixpkgs.nixlore.dev>
References: <595769@nixpkgs.nixlore.dev> <595769.rc4845444426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595769#discussion_r4847671521
X-GitHub-Login: magnetophon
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

Oh, sorry, the link I gave you is for the binary, we need the source.
I can't seem to find that on there, but I have the feeling I'm doing it wrong...
