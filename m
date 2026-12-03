From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Thu, 03 Dec 2026 17:06:38 +0000
Message-ID: <569488.rc4788375300@nixpkgs.nixlore.dev>
In-Reply-To: <569488.patch.7a689b65a86a@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.patch.7a689b65a86a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4788375300
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
> @@ -0,0 +1,112 @@
> [...]
> +Do not add other options at the top level of an entry. That level is for the contract.
> +The contract type declares the options at the top level, and a new version of the contract type can add an option there.
> +The contract type and the providers do not agree on the names of the provider options.
> +If a provider declares an option at the top level, a new option of the contract type can have the same name, and the two declarations then conflict.
> +In `providerOptions`, an option of the provider cannot conflict with an option of the contract type.
> +`request` and `response` are not in a namespace, because the contract type declares them.
> +
> +Example, a simplified version of the provider option `testing.hardcoded-secret.fileSecrets`:

(optional) This may be a bit of a taste issue, but I find inline code highly distracting in most situations. Because here your prose is really for describing the use case, the motivation, the context, not any particular specifics of the program components. 

```suggestion
Example, a simplified version of the provider option for hard-coded secrets stored in a file, to be used in tests:
```

This suggestion is a bit too verbose for my taste, I'd actually move the contextual introduction to the beginning, where you explain your choice of the example. So I'm leaving it just for illustration.
