From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add system-wide atuin program option
Date: Wed, 08 Apr 2026 12:07:49 +0000
Message-ID: <498887.rc3051195439@nixpkgs.nixlore.dev>
In-Reply-To: <498887.patch.3770285fd9bd@nixpkgs.nixlore.dev>
References: <498887@nixpkgs.nixlore.dev> <498887.patch.3770285fd9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498887#discussion_r3051195439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/atuin-programs.nix b/nixos/tests/atuin-programs.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +    # Check shell integration - verify the init scripts can be sourced without error
> +    machine.succeed("bash -c 'eval \"$(atuin init bash)\"'")
> +    machine.succeed("zsh -c 'eval \"$(atuin init zsh)\"'")
> +    machine.succeed("fish -c 'atuin init fish | source'")
> +
> +    # Verify config file was created
> +    machine.succeed("test -f /etc/xdg/atuin/config.toml")

```suggestion
```
