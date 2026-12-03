From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Thu, 03 Dec 2026 21:01:23 +0000
Message-ID: <569488.rc4791436173@nixpkgs.nixlore.dev>
In-Reply-To: <569488.rc4788332072@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.rc4788332072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4791436173
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
> @@ -0,0 +1,112 @@
> [...]
> +
> +## Providers {#contracts-providers}
> +
> +A provider declares an attribute set of submodules that import the same interface module.
> +The provider sets a `default` for each option in `response`, and uses the options in `request` to make the resource.
> +
> +Options that are specific to the provider go in `providerOptions`.
> +Do not add other options at the top level of an entry. That level is for the contract.

thanks - i removed this now
