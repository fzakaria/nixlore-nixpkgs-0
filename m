From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 06 Jan 2026 00:24:03 +0000
Message-ID: <446307.rc2663171876@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2663171876
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -18,21 +14,19 @@
> [...]
>  
> -- `cargo-codspeed` has been updated from `3.0.5` to `4.2.0`. Version `4.0.0` includes breaking changes. For more information read the [changelog for 4.0.0](https://github.com/CodSpeedHQ/codspeed-rust/releases/tag/v4.0.0).
> -
>  - `corepack_latest` has been removed, as Corepack is no longer distributed with Node.js.
>  
>  - `spoof` has been removed, as there are many issues upstream with it working on modern OS versions, and it appears to be unmaintained.
>  
> +- `crowdsec` module refactored to fix some bugs and improve UX

`crowdsec` module has been rewritten to fix bugs and apply sane default values
