From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Thu, 03 Dec 2026 17:11:25 +0000
Message-ID: <569488.rc4788439179@nixpkgs.nixlore.dev>
In-Reply-To: <569488.patch.7a689b65a86a@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.patch.7a689b65a86a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4788439179
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
> @@ -0,0 +1,112 @@
> [...]
> +  testing.hardcoded-secret.fileSecrets."stash-password" = {
> +    request = config.services.stash.passwordSecret.request;
> +    providerOptions.content = "MyPassword";
> +  };
> +}
> +```
> +
> +To use a different provider, change these two definitions.

This needs to be danced out.
