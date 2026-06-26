From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services: add some generalization options
Date: Fri, 26 Jun 2026 18:29:31 +0000
Message-ID: <535695.rc3483376705@nixpkgs.nixlore.dev>
In-Reply-To: <535695.patch.aae4936e0734@nixpkgs.nixlore.dev>
References: <535695@nixpkgs.nixlore.dev> <535695.patch.aae4936e0734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535695#discussion_r3483376705
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -49,6 +50,50 @@ in
> [...]
> +        Notification protocol you want to use.
> +      '';
>      };
>    };
> +
> +  config.assertions = [
> +    {
> +      assetion = (config.process.reloadSignal && config.process.reloadCommand);

```suggestion
      assertion = (config.process.reloadSignal && config.process.reloadCommand);
```

typo missing r
