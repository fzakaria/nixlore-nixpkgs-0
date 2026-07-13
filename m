From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Mon, 13 Jul 2026 18:01:48 +0000
Message-ID: <535285.rc3572990589@nixpkgs.nixlore.dev>
In-Reply-To: <535285@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3572990589
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esphome/default.nix b/pkgs/development/python-modules/esphome/default.nix
> @@ -0,0 +1,267 @@
> [...]
> +    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +      installShellCompletion --cmd esphome \
> +        --bash <(${register-python-argcomplete} -s bash $out/bin/esphome) \
> +        --fish <(${register-python-argcomplete} -s fish $out/bin/esphome) \
> +        --zsh <(${register-python-argcomplete} -s zsh $out/bin/esphome)
> +    '';
> +
> +  doInstallCheck = true;

```suggestion
```
