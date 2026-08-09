From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixieditor: 2.1.1.5->2.1.2.2
Date: Sun, 09 Aug 2026 20:50:42 +0000
Message-ID: <547665.rc3745217037@nixpkgs.nixlore.dev>
In-Reply-To: <547665.rc3689512750@nixpkgs.nixlore.dev>
References: <547665@nixpkgs.nixlore.dev> <547665.rc3689512750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547665#discussion_r3745217037
X-GitHub-Login: pbsds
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

yes
