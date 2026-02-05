From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses.plugins.*: set pname
Date: Thu, 05 Feb 2026 21:37:45 +0000
Message-ID: <486594.rc2771262521@nixpkgs.nixlore.dev>
In-Reply-To: <486594.patch.9e31aa9ff90d@nixpkgs.nixlore.dev>
References: <486594@nixpkgs.nixlore.dev> <486594.patch.9e31aa9ff90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486594#discussion_r2771262521
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
> @@ -13,15 +13,15 @@ rec {
>    # to be used when building more advanced builders.
>    buildEclipsePluginBase =
>      {
> -      name,
> +      pluginName,

```suggestion
      name ?  "eclipse-plugin-${args.pname}-${args.version}",
```
