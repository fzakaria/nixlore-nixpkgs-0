From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-patina: init at 1.7.0
Date: Sat, 13 Jun 2026 13:07:46 +0000
Message-ID: <530825.rc3407995533@nixpkgs.nixlore.dev>
In-Reply-To: <530825.patch.df57414e817c@nixpkgs.nixlore.dev>
References: <530825@nixpkgs.nixlore.dev> <530825.patch.df57414e817c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530825#discussion_r3407995533
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-patina/package.nix b/pkgs/by-name/zs/zsh-patina/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-sPlIT3UHtq+5+bpfrSPPfVXTdmqjEq+6k9tPShhG7h0=";
> +  };
> +
> +  cargoHash = "sha256-j2MwEwQhSCUCwANAxr0aZjJ9iS0cGzRRttfK8LONEpg=";
> +
> +  passthru.updateScript = nix-update-script { };
> +

```suggestion
doInstallCheck = true;
nativeInstallCheckInputs = [ versionCheckHook ];
```
Some basic testing would be nice. Just don't forget to add versionCheckHook as an input
