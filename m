From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pianobar: fix build/run-time
Date: Sun, 16 Nov 2025 17:34:56 +0000
Message-ID: <462300.rc2532111036@nixpkgs.nixlore.dev>
In-Reply-To: <462300.patch.2595b15281d3@nixpkgs.nixlore.dev>
References: <462300@nixpkgs.nixlore.dev> <462300.patch.2595b15281d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462300#discussion_r2532111036
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pianobar/package.nix b/pkgs/by-name/pi/pianobar/package.nix
> @@ -6,7 +6,7 @@
>    libao,
>    json_c,
>    libgcrypt,
> -  ffmpeg,
> +  ffmpeg_7,

```suggestion
  ffmpeg,
```
not needed: https://github.com/NixOS/nixpkgs/pull/462282
