From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v4l2-relayd: 0.1.5 -> 0.2.0
Date: Sun, 29 Nov 2026 22:57:25 +0000
Message-ID: <523174.rc4733581557@nixpkgs.nixlore.dev>
In-Reply-To: <523174.patch.9f24a2c319f8@nixpkgs.nixlore.dev>
References: <523174@nixpkgs.nixlore.dev> <523174.patch.9f24a2c319f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523174#discussion_r4733581557
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/v4/v4l2-relayd/package.nix b/pkgs/by-name/v4/v4l2-relayd/package.nix
> @@ -42,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      description = "Streaming relay for v4l2loopback using GStreamer";
>      mainProgram = "v4l2-relayd";
> -    homepage = "https://git.launchpad.net/v4l2-relayd";
> +    homepage = "https://gitlab.com/vicamo/v4l2-relayd";
>      license = lib.licenses.gpl2Only;
>      maintainers = with lib.maintainers; [ betaboon ];
>      platforms = [ "x86_64-linux" ];

```suggestion
    platforms = lib.platforms.linux;
```
