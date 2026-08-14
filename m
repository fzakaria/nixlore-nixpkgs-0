From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreqos: init at 2.2
Date: Fri, 14 Aug 2026 10:06:31 +0000
Message-ID: <549846.rc3782814704@nixpkgs.nixlore.dev>
In-Reply-To: <549846.rc3782144543@nixpkgs.nixlore.dev>
References: <549846@nixpkgs.nixlore.dev> <549846.rc3782144543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549846#discussion_r3782814704
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/libreqos.nix b/nixos/modules/services/networking/libreqos.nix
> @@ -0,0 +1,177 @@
> [...]
> +    assertions = [
> +      {
> +        assertion = (cfg.settings ? bridge) != (cfg.settings ? single_interface);
> +        message = "services.libreqos.settings must contain exactly one of the `bridge` or `single_interface` sections";
> +      }
> +    ];
> +
> +    services.libreqos.settings = {

there are quite a few i guess but i'm a bit too lazy to work on them... lets keep freeform for now ;)
