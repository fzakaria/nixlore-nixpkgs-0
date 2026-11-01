From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Sun, 01 Nov 2026 15:49:39 +0000
Message-ID: <579760.rc4436301475@nixpkgs.nixlore.dev>
In-Reply-To: <579760.rc4425302943@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.rc4425302943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4436301475
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/identity.nix b/lib/services/identity.nix
> @@ -0,0 +1,147 @@
> [...]
> +    Any modular service configuration is a valid value: the built-in
> +    `absoluteServicePath` option serves as the tag that identifies it as one.
> +    This is the same idiom as nixops4's resource reference type, which checks
> +    for its `absoluteMemberPath` option.
> +  */
> +  modularService = lib.mkOptionType {
> +    name = "modular-service";
> +    description = "modular service reference";

`identity.sameUser`, not specific to Nixpkgs, but the ability to reference services easily is kind of a core piece of functionality, so the modular services library is a good place for it.
