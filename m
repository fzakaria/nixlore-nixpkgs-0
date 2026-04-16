From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Thu, 16 Apr 2026 23:26:56 +0000
Message-ID: <482922.rc3096958609@nixpkgs.nixlore.dev>
In-Reply-To: <482922.r4124936678@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.r4124936678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r3096958609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -95,6 +95,20 @@
> [...]
>  
> +- `services.komodo-periphery` has been updated to support version 2.0.0 with new authentication mechanisms, reorganized configuration options, and enhanced security. Key changes:
> +  - Inbound mode options have been reorganized under `inbound.*` namespace:
> +    - `port` → `inbound.port`
> +    - `bindIp` → `inbound.bindIp`
> +    - `allowedIps` → `inbound.allowedIps`
> +    - `ssl.*` → `inbound.ssl.*`
> +    - `serverEnabled` → `inbound.serverEnabled`

Use mkRenamedOptionModule and change the text to just mention that some options got renamed.
