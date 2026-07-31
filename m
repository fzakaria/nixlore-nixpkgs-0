From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixieditor: 2.1.1.5->2.1.2.2
Date: Fri, 31 Jul 2026 09:40:47 +0000
Message-ID: <547665.rc3689512750@nixpkgs.nixlore.dev>
In-Reply-To: <547665.patch.a849f8cc82d1@nixpkgs.nixlore.dev>
References: <547665@nixpkgs.nixlore.dev> <547665.patch.a849f8cc82d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547665#discussion_r3689512750
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
> @@ -182,7 +182,7 @@ buildDotnetModule (finalAttrs: {
>      platforms = [
>        "x86_64-linux"
>        "aarch64-linux"
> -      "aarch64-darwin"
> +      # "aarch64-darwin"    # Temporary disable until the missing DeviceId.Mac missing dependecy get's solved

mark as broken instead
