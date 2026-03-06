From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: convert `sleep.extraConfig` to RFC42-style settings
Date: Fri, 06 Mar 2026 22:26:24 +0000
Message-ID: <493223.rc2898166011@nixpkgs.nixlore.dev>
In-Reply-To: <493223.patch.d446c73c0a96@nixpkgs.nixlore.dev>
References: <493223@nixpkgs.nixlore.dev> <493223.patch.d446c73c0a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493223#discussion_r2898166011
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -853,6 +854,11 @@ in
>        NixOS does not officially support this configuration and might cause your system to be unbootable in future versions. You are on your own.
>      '')
>      (mkRemovedOptionModule [ "systemd" "extraConfig" ] "Use systemd.settings.Manager instead.")
> +    (mkRemovedOptionModule [

Should have been renamed for at least one release cycle if compatible
