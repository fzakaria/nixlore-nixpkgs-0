From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: factorize remote-server executable name
Date: Tue, 10 Feb 2026 10:58:16 +0000
Message-ID: <489013.rc2787270237@nixpkgs.nixlore.dev>
In-Reply-To: <489013.rc2787257146@nixpkgs.nixlore.dev>
References: <489013@nixpkgs.nixlore.dev> <489013.rc2787257146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489013#discussion_r2787270237
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -50,7 +50,11 @@ assert withGLES -> stdenv.hostPlatform.isLinux;
>  
>  let
>    channel = "stable";
> +  version = "0.221.5";
> +
>    executableName = "zeditor";
> +  remoteServerExecutableName = "zed-remote-server-${channel}-${version}+${channel}";

Sure! I pushed an update.
