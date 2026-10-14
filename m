From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradient: init at 2.0.0, gradient-cli: init at 2.0.0, nixos/gradient: init module
Date: Wed, 14 Oct 2026 11:06:34 +0000
Message-ID: <506976.rc4269965513@nixpkgs.nixlore.dev>
In-Reply-To: <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
References: <506976@nixpkgs.nixlore.dev> <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506976#discussion_r4269965513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gradient/worker.nix b/nixos/modules/services/continuous-integration/gradient/worker.nix
> @@ -0,0 +1,246 @@
> [...]
> +      example = {
> +        GRADIENT_WORKER_SERVER_URL = "wss://gradient.example.com/proto";
> +        GRADIENT_WORKER_BUILD_MAX_CONCURRENT = 8;
> +      };
> +      description = ''
> +        Environment variables of the Gradient worker. The
> +        [configuration reference](https://github.com/wavelens/gradient) lists every variable and
> +        its default. `null` unsets a variable.

```suggestion
       Environment variables of the Gradient worker.
       The [configuration reference](https://github.com/wavelens/gradient) lists every variable and its default.
       Set a variable to `null` to unset it.
```
