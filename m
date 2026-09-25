From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] grist-core: init at 1.7.19
Date: Fri, 25 Sep 2026 08:53:32 +0000
Message-ID: <566754.rc4102855875@nixpkgs.nixlore.dev>
In-Reply-To: <566754@nixpkgs.nixlore.dev>
References: <566754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566754#discussion_r4102855875
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grist-core.nix b/nixos/modules/services/web-apps/grist-core.nix
> @@ -0,0 +1,266 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = cfg.environment.GRIST_SANDBOX_FLAVOR == "gvisor";
> +        message = "grist only supports gvisor sandboxing";

```suggestion
        message = "The current Grist module only supports gVisor sandboxing";
```
