From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] badgemagic: init
Date: Sun, 04 Jan 2026 09:16:09 +0000
Message-ID: <476781.rc2659525068@nixpkgs.nixlore.dev>
In-Reply-To: <476781.patch.3e5d10c572a1@nixpkgs.nixlore.dev>
References: <476781@nixpkgs.nixlore.dev> <476781.patch.3e5d10c572a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476781#discussion_r2659525068
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/badgemagic-rs/package.nix b/pkgs/by-name/ba/badgemagic-rs/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pkg-config,
> +  dbus,
> +  systemd,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "badgemagic-rs";
> +  version = "unstable-2025-07-15";

```suggestion
  version = "0.1.0-unstable-2025-07-15";
```
