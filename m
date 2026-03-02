From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aw-watcher-media-player: init at 1.1.1
Date: Mon, 02 Mar 2026 12:33:37 +0000
Message-ID: <456584.rc2872199707@nixpkgs.nixlore.dev>
In-Reply-To: <456584.patch.de4cbac5939b@nixpkgs.nixlore.dev>
References: <456584@nixpkgs.nixlore.dev> <456584.patch.de4cbac5939b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456584#discussion_r2872199707
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aw-watcher-media-player/package.nix b/pkgs/by-name/aw/aw-watcher-media-player/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  meta = {
> +    description = "Watcher of system's currently playing media for ActivityWatch";
> +    homepage = "https://github.com/2e3s/aw-watcher-media-player";
> +    license = lib.licenses.unlicense;
> +    maintainers = [ lib.maintainers.giggio ];
> +    mainProgram = "aw-watcher-media-player";
> +    platforms = lib.platforms.linux;

Upstream seems to support darwin/macOS as well?
