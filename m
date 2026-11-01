From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphhopper: make the dependencies more stable to avoid constant hash changes
Date: Sun, 01 Nov 2026 17:20:33 +0000
Message-ID: <581051.rc4436610976@nixpkgs.nixlore.dev>
In-Reply-To: <581051.rc4431571355@nixpkgs.nixlore.dev>
References: <581051@nixpkgs.nixlore.dev> <581051.rc4431571355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581051#discussion_r4436610976
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphhopper/version.toml b/pkgs/by-name/gr/graphhopper/version.toml
> @@ -5,4 +5,4 @@ mapsBundle = "0.0.0-f171bcf55e447bf494348dd274cd377b73c951f6"
>  [hash]
>  src = "sha256-On4ovNr5MRRafpkhrpcKxRUgs5AwdtD5BD7AmC+iTj0="
>  mapsBundle = "sha256-ehwWBIuYBwXu7W7uHYYuGl0lS4s6Tm5c4BfKPkY+w0A="
> -mvnDeps = "sha256-dCqPqB6UTrJQyYJk/NvamD6sGK7sNeJ3FkGWxSKcBAk="
> +mvnDeps = "sha256-tTJZ88vYPp1U35FClpKXB0WcwXF6N2/Wm5xRlZu0EiQ="

It is still working on my side... No idea what's going on! I just pulled from master, can you try again? Something related to different platform maybe?
