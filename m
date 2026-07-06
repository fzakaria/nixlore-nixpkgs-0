From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.prometheus-fastapi-instrumentator: 7.1.0 -> 8.0.2
Date: Mon, 06 Jul 2026 08:09:22 +0000
Message-ID: <538898.rc3527307823@nixpkgs.nixlore.dev>
In-Reply-To: <538898.patch.41321233001a@nixpkgs.nixlore.dev>
References: <538898@nixpkgs.nixlore.dev> <538898.patch.41321233001a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538898#discussion_r3527307823
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix b/pkgs/development/python-modules/prometheus-fastapi-instrumentator/default.nix
> @@ -7,22 +7,24 @@
>    devtools,
>    fastapi,
>    httpx,

Are you sure both `httpx` and `httpx2` are needed? My guess is that the latter replaces the former.
