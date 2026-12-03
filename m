From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Thu, 03 Dec 2026 17:04:28 +0000
Message-ID: <569488.rc4788346989@nixpkgs.nixlore.dev>
In-Reply-To: <569488.patch.7a689b65a86a@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.patch.7a689b65a86a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4788346989
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
> @@ -0,0 +1,112 @@
> [...]
> +A consumer can also accept a value with or without a contract in one option, with `types.oneOf [ types.path contractType ]`.
> +
> +## Providers {#contracts-providers}
> +
> +A provider declares an attribute set of submodules that import the same interface module.
> +The provider sets a `default` for each option in `response`, and uses the options in `request` to make the resource.
> +
> +Options that are specific to the provider go in `providerOptions`.

Pretty sure this is an extra use case that deserves its own section.
