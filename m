From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Sat, 13 Jun 2026 21:28:31 +0000
Message-ID: <523179.rc3408632347@nixpkgs.nixlore.dev>
In-Reply-To: <523179.r4432123946@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev> <523179.r4432123946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3408632347
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -79,6 +80,9 @@ pythonPackages.buildPythonApplication rec {
>      #                          ^^^^^^^^^^^^^^^
>      # E   IndexError: tuple index out of range
>      ./fix-webserver-tests-in-sandbox.patch
> +
> +    # https://github.com/music-assistant/server/pull/3979
> +    ./do-not-try-to-use-quantized-engine-that-does-not-work.patch

https://github.com/music-assistant/server/pull/3979#discussion_r3298496186

Fix this review comment.
