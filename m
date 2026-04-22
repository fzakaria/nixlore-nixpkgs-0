From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins.fish-scripting: init at 0-unstable-2024-09-19
Date: Wed, 22 Apr 2026 18:58:48 +0000
Message-ID: <512482.rc3126268874@nixpkgs.nixlore.dev>
In-Reply-To: <512482.patch.4382d5e7777a@nixpkgs.nixlore.dev>
References: <512482@nixpkgs.nixlore.dev> <512482.patch.4382d5e7777a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512482#discussion_r3126268874
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/fish-scripting.nix b/pkgs/shells/fish/plugins/fish-scripting.nix
> @@ -0,0 +1,23 @@
> +{
> +  lib,
> +  buildFishPlugin,
> +  fetchFromGitHub,
> +}:
> +buildFishPlugin {
> +  pname = "fish-scripting";
> +  version = "unstable-2024-09-19";

```suggestion
  version = "0-unstable-2024-09-19";
```
