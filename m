From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] xfce.*: move to top-level
Date: Sun, 28 Dec 2025 12:13:25 +0000
Message-ID: <474484.rc2649664863@nixpkgs.nixlore.dev>
In-Reply-To: <474484.patch.f4aefc7e99e8@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev> <474484.patch.f4aefc7e99e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484#discussion_r2649664863
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -62,7 +62,7 @@
>  
>  - `services.openssh.settings.AcceptEnv` now explicitly defined as an option that takes a list of strings, to facilitate option merging. Setting it to a string value is no longer supported.
>  
> -- Xfce panel plugins have been moved to top level (e.g. if you previously added `pkgs.xfce.xfce4-whiskermenu-plugin` to `environment.systemPackages`, you will need to change it to `pkgs.xfce4-whiskermenu-plugin`).
> +- The `xfce` package scope has been removed, and all xfce packages have been moved to top level (e.g. if you previously added `pkgs.xfce.xfce4-whiskermenu-plugin` to `environment.systemPackages`, you will need to change it to `pkgs.xfce4-whiskermenu-plugin`).

> The `xfce` package scope has been removed

Similar to cinnamon I think I will likely remove the scope one NixOS release later (i.e. 26.11) so users know what should be migrated. (I edited the release notes)
