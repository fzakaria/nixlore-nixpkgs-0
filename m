From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lavalink: refactor
Date: Fri, 06 Mar 2026 01:37:27 +0000
Message-ID: <483466.rc2893290370@nixpkgs.nixlore.dev>
In-Reply-To: <483466@nixpkgs.nixlore.dev>
References: <483466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483466#discussion_r2893290370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -150,6 +152,36 @@
>  
>  - Added `dell-bios-fan-control` package and service.
>  
> +- The option {option}`services.lavalink.plugins` has changed significantly. Instead of being a list of plugin settings and their fetchers in one set, it

```suggestion
- The option {option}`services.lavalink.plugins` has changed slightly. Instead of being a list of plugin settings and their fetchers in one set, it
```
