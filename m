From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octopus: modernize
Date: Sun, 04 Oct 2026 17:22:52 +0000
Message-ID: <570086.rc4178597904@nixpkgs.nixlore.dev>
In-Reply-To: <570086.patch.d47880b13fe0@nixpkgs.nixlore.dev>
References: <570086@nixpkgs.nixlore.dev> <570086.patch.d47880b13fe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570086#discussion_r4178597904
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octopus/package.nix b/pkgs/by-name/oc/octopus/package.nix
> @@ -166,6 +170,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      description = "Real-space time dependent density-functional theory code";
>      homepage = "https://octopus-code.org";
> +    changelog = "https://gitlab.com/octopus-code/octopus/-/releases/${finalAttrs.src.tag}";

This page just shows the releases on the gitlab page, but does not list any release notes or changes.

```suggestion
    changelog = "https://www.octopus-code.org/documentation/16/releases/changes/";
```
