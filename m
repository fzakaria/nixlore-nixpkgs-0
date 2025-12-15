From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/reaction: init
Date: Mon, 15 Dec 2025 08:25:41 +0000
Message-ID: <468019.rc2618444283@nixpkgs.nixlore.dev>
In-Reply-To: <468019.patch.10c4b77c91b5@nixpkgs.nixlore.dev>
References: <468019@nixpkgs.nixlore.dev> <468019.patch.10c4b77c91b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468019#discussion_r2618444283
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -18,6 +18,8 @@
>  
>  - [ImmichFrame](https://immichframe.dev/), display your photos from Immich as a digital photo frame. Available as `services.immichframe`.
>  
> +- [reaction](https://reaction.ppom.me/), A daemon that scans program outputs for repeated patterns, and takes action; A modern alternative to fail2ban. Available as [services.reaction](#opt-services.reaction.enable).

Make description more clear.

```suggestion
- [reaction](https://reaction.ppom.me/), a daemon that scans program outputs for repeated patterns, and takes action. A common usage is to scan ssh and webserver logs, and to ban hosts that cause multiple authentication errors. A modern alternative to fail2ban. Available as [services.reaction](#opt-services.reaction.enable).
```
