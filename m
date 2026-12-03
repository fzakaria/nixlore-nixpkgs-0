From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Thu, 03 Dec 2026 16:51:07 +0000
Message-ID: <569488.rc4788171897@nixpkgs.nixlore.dev>
In-Reply-To: <569488.patch.7a689b65a86a@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.patch.7a689b65a86a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4788171897
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
> @@ -0,0 +1,112 @@
> [...]
> +This chapter describes how contracts work in general.
> +The examples use the file secrets contract type `lib.contracts.fileSecrets`, its consumer `services.stash` and its test provider `testing.hardcoded-secret`.
> +For the `request` and `response` options of a contract type and the behavior of a provider, refer to the options of the provider, for example [](#opt-testing.hardcoded-secret.fileSecrets).
> +
> +## Consumers {#contracts-consumers}
> +
> +A consumer declares an option with a submodule type that imports the interface module.
> +With option declaration merging, the consumer can add a `default` to an option of the interface, or make it `readOnly`.

This is not motivated. After closely staring at it, it becomes evident that you want to demonstrate how to bake application-specific values into the call. Not sure this is already needed here, but at the least it should be declared as such.
