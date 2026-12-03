From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Thu, 03 Dec 2026 17:19:43 +0000
Message-ID: <569488.rc4788562107@nixpkgs.nixlore.dev>
In-Reply-To: <569488.rc4788270731@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.rc4788270731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4788562107
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
> @@ -0,0 +1,112 @@
> [...]
> +A consumer can keep an option without a contract next to the contract option.
> +For example, `services.stash.passwordFile` takes a plain path.
> +If the user sets `services.stash.passwordSecret`, the module sets `passwordFile` to `cfg.passwordSecret.response.path` with `lib.mkDefault`.
> +A consumer can also accept a value with or without a contract in one option, with `types.oneOf [ types.path contractType ]`.
> +
> +## Providers {#contracts-providers}
> +
> +A provider declares an attribute set of submodules that import the same interface module.

You may even want to have a tiny extra section after the main parts that shows how to wire a second consumer.
