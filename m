From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toppler: drop
Date: Tue, 11 Aug 2026 06:13:07 +0000
Message-ID: <551344.rc3755641990@nixpkgs.nixlore.dev>
In-Reply-To: <551344.patch.8348017c6890@nixpkgs.nixlore.dev>
References: <551344@nixpkgs.nixlore.dev> <551344.patch.8348017c6890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551344#discussion_r3755641990
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2420,6 +2420,7 @@ mapAliases {
>    tokyonight-gtk-theme = throw "'tokyonight-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
>    tomcat_connectors = throw "'tomcat_connectors' has been renamed to/replaced by 'apacheHttpdPackages.mod_jk'"; # Converted to throw 2025-10-27
>    tooling-language-server = deputy; # Added 2025-06-22
> +  toppler = throw "'toppler' has been removed because it was unmaintained upstream and depended on 'gimp2', which is deprecated and rely on GTK 2."; # Added 2026-08-10

```suggestion
  toppler = throw "'toppler' has been removed because it was unmaintained upstream and depended on 'gimp2', which is deprecated and relies on GTK 2."; # Added 2026-08-10
```
