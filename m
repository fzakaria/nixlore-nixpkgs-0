From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] gajim: add changelog, haansn08 to maintainers
Date: Wed, 15 Jul 2026 08:43:46 +0000
Message-ID: <542155.rc3585762305@nixpkgs.nixlore.dev>
In-Reply-To: <542155.patch.de79f2d1aee1@nixpkgs.nixlore.dev>
References: <542155@nixpkgs.nixlore.dev> <542155.patch.de79f2d1aee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542155#discussion_r3585762305
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gajim/default.nix b/pkgs/applications/networking/instant-messengers/gajim/default.nix
> @@ -141,6 +141,7 @@ python3.pkgs.buildPythonApplication rec {
>    meta = {
>      homepage = "http://gajim.org/";
>      description = "Jabber client written in PyGTK";
> +    changelog = "https://dev.gajim.org/gajim/gajim/-/blob/${finalAttrs.version}/ChangeLog";

```suggestion
    changelog = "https://dev.gajim.org/gajim/gajim/-/blob/${finalAttrs.src.tag}/ChangeLog";
```
Probably better, since in version 2.4.7.1, we also have this "+win" suffix.
