From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Sun, 02 Aug 2026 20:52:34 +0000
Message-ID: <495515.rc3700274254@nixpkgs.nixlore.dev>
In-Reply-To: <495515.patch.5ebe7da9ffb8@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev> <495515.patch.5ebe7da9ffb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#discussion_r3700274254
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -16,6 +16,8 @@
>    +nixpkgs.url = "https://channels.nixos.org/nixos-26.05/nixexprs.tar.zst";
>    ```
>  
> +- `sing-box` now supports NaïveProxy outbounds.

out of curiosity, was it intentional to put this in the "Highlights" section instead of, say, "Other Notable Changes"? from what I can see historically, "Highlights" *tends* to be things related to platform support or major cross-cutting changes/updates that are expected to affect a lot (e.g. major compiler/language version updates), and sing-box doesn't *seem* like it warrants that. (though i don't feel strongly here, it just seemed a little odd)
