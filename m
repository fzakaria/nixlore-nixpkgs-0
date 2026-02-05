From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses.plugins.*: set pname
Date: Thu, 05 Feb 2026 21:42:21 +0000
Message-ID: <486594.rc2771276463@nixpkgs.nixlore.dev>
In-Reply-To: <486594.patch.9e31aa9ff90d@nixpkgs.nixlore.dev>
References: <486594@nixpkgs.nixlore.dev> <486594.patch.9e31aa9ff90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486594#discussion_r2771276463
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
> @@ -75,15 +75,15 @@ rec {
>    # `features` and `plugins`. All features and plugins inside these
>    # directories will be installed.
>    buildEclipseUpdateSite =
> -    { name, ... }@attrs:
> +    { pluginName, ... }@attrs:

```suggestion
    { name ? "eclipse-plugin-${args.pname}-${args.version}", ... }@attrs:
```
