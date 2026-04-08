From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add system-wide atuin program option
Date: Wed, 08 Apr 2026 12:07:08 +0000
Message-ID: <498887.rc3051192131@nixpkgs.nixlore.dev>
In-Reply-To: <498887.patch.3770285fd9bd@nixpkgs.nixlore.dev>
References: <498887@nixpkgs.nixlore.dev> <498887.patch.3770285fd9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498887#discussion_r3051192131
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/atuin-programs.nix b/nixos/tests/atuin-programs.nix
> @@ -0,0 +1,44 @@
> [...]
> +      zsh.enable = true;
> +
> +      atuin = {
> +        enable = true;
> +        enableBashIntegration = true;
> +        enableFishIntegration = true;
> +        enableZshIntegration = true;
> +        daemon.enable = true;

```suggestion
```
with my suggestions above this is no longer required
