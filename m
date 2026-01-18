From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searxng: 0-unstable-2025-11-25 -> 0-unstable-2026-01-11
Date: Sun, 18 Jan 2026 19:00:30 +0000
Message-ID: <480548.rc2702645845@nixpkgs.nixlore.dev>
In-Reply-To: <480548.patch.f180c68f25e7@nixpkgs.nixlore.dev>
References: <480548@nixpkgs.nixlore.dev> <480548.patch.f180c68f25e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480548#discussion_r2702645845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
> @@ -62,9 +60,7 @@ python.pkgs.toPythonModule (
>        with python.pkgs;
>        [
>          babel
> -        brotli

see https://github.com/searxng/searxng/commit/7af922c9dfff6e60974eb2dfcb1399f4573820f4 , https://github.com/searxng/searxng/commit/7351c38e6c7fb1386efafc1685a634f8a1bd1d84 and https://github.com/searxng/searxng/commit/164167dea0a0823845de42188818e7f80262aa71
