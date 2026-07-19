From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeconnect: add openFirewall option
Date: Sun, 19 Jul 2026 12:32:50 +0000
Message-ID: <543442.rc3610553730@nixpkgs.nixlore.dev>
In-Reply-To: <543442.patch.7008741788d8@nixpkgs.nixlore.dev>
References: <543442@nixpkgs.nixlore.dev> <543442.patch.7008741788d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543442#discussion_r3610553730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -146,6 +146,8 @@
>  
>  - `zoneminder` has been updated to 1.38.x release. See [upstream release note](https://github.com/ZoneMinder/zoneminder/releases/tag/1.38.0). While database migration should happen automatically, it's recommended that you make a backup of the database before upgrading your system.
>  
> +- `programs.kdeconnect` gained an [`openFirewall`](#opt-programs.kdeconnect.openFirewall) option (defaults to `true`, preserving previous behavior), allowing the firewall ports (1714-1764) to be opened independently of installing the package. This is useful when the `kdeconnect-kde` package is managed elsewhere (e.g. via Home Manager) and only the system-level firewall rule is still needed.

```suggestion
- `programs.kdeconnect` gained an [`openFirewall`](#opt-programs.kdeconnect.openFirewall) option (defaults to `true`, preserving previous behavior), allowing the firewall ports (1714-1764) to be opened independently of installing the package.
```
