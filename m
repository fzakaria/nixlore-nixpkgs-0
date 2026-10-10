From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex: add voice support
Date: Sat, 10 Oct 2026 09:46:35 +0000
Message-ID: <566925.rc4237218052@nixpkgs.nixlore.dev>
In-Reply-To: <566925.patch.90f0ad6eb21e@nixpkgs.nixlore.dev>
References: <566925@nixpkgs.nixlore.dev> <566925.patch.90f0ad6eb21e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566925#discussion_r4237218052
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -5,42 +5,102 @@
> [...]
>    ripgrep,
>    versionCheckHook,
> +  writeText,
>    installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
>    _experimental-update-script-combinators,
>  }:
> +let
> +  voiceSupport =

```suggestion
  supportsVoice =
```

Detail: Would be clearer for me.
