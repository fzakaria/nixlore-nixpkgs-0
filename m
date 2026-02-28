From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Sat, 28 Feb 2026 12:49:50 +0000
Message-ID: <491124.rc2867445985@nixpkgs.nixlore.dev>
In-Reply-To: <491124.rc2867248594@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev> <491124.rc2867248594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#discussion_r2867445985
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +      ''}
> +  ''
> +  + lib.optionalString installManPages ''
> +    installManPage target/debug/build/voxtype-*/out/man/*
> +  ''
> +  + lib.optionalString installShellCompletions ''
> +    installShellCompletion packaging/completions/voxtype.{bash,zsh,fish}
> +  '';

Thanks, yeah, now it does version check

```
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 0.6.3 in the output of the command /nix/store/kji44i1b0slpkfijv990pgwgk3kfdbk0-voxtype-0.6.3/bin/voxtype --version
voxtype 0.6.3
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
```
