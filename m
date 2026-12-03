From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Thu, 03 Dec 2026 21:04:06 +0000
Message-ID: <569488.rc4791467719@nixpkgs.nixlore.dev>
In-Reply-To: <569488.rc4788313791@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.rc4788313791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4791467719
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
> @@ -0,0 +1,112 @@
> [...]
> +For example, `services.stash.passwordFile` takes a plain path.
> +If the user sets `services.stash.passwordSecret`, the module sets `passwordFile` to `cfg.passwordSecret.response.path` with `lib.mkDefault`.
> +A consumer can also accept a value with or without a contract in one option, with `types.oneOf [ types.path contractType ]`.
> +
> +## Providers {#contracts-providers}
> +
> +A provider declares an attribute set of submodules that import the same interface module.
> +The provider sets a `default` for each option in `response`, and uses the options in `request` to make the resource.

thanks, fair enough.
what's needed here is actually the other way around - and i clarified the text to that extent now.
