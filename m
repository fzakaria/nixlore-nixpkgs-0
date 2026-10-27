From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Tue, 27 Oct 2026 16:24:30 +0000
Message-ID: <569488.rc4391288968@nixpkgs.nixlore.dev>
In-Reply-To: <569488.patch.7a689b65a86a@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.patch.7a689b65a86a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4391288968
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
> @@ -0,0 +1,110 @@
> [...]
> +
> +```nix
> +{ config, ... }:
> +{
> +  services.stash.passwordFile.response =
> +    config.testing.hardcoded-secret.fileSecrets.stash-password.response;
> +
> +  testing.hardcoded-secret.fileSecrets.stash-password = {

```suggestion
-  testing.hardcoded-secret.fileSecrets.stash-password = {
+  testing.hardcoded-secret.fileSecrets."stash-password" = {
```
