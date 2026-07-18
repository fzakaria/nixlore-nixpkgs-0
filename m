From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudflare-warp: 2026.3.846.0 -> 2026.6.836.0 (Darwin: 2026.6.822.0)
Date: Sat, 18 Jul 2026 18:48:44 +0000
Message-ID: <542553.rc3608966085@nixpkgs.nixlore.dev>
In-Reply-To: <542553.patch.5207a59834f5@nixpkgs.nixlore.dev>
References: <542553@nixpkgs.nixlore.dev> <542553.patch.5207a59834f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542553#discussion_r3608966085
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudflare-warp/package.nix b/pkgs/by-name/cl/cloudflare-warp/package.nix
> @@ -135,44 +206,108 @@ stdenv.mkDerivation (finalAttrs: {
>          mv etc $out
>          patchelf --replace-needed libpcap.so.0.8 ${libpcap}/lib/libpcap.so $out/bin/warp-dex
>          mv lib/systemd/system $out/lib/systemd/
> +
> +        # Upstream changed paths to /bin/ in newer versions

```suggestion

```

comments should only describe what the reader's looking at, someone reading in the future won't know/care that the paths were different in the past
