From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/rancher: merge auto deploy and configuration tests
Date: Wed, 07 Jan 2026 20:33:05 +0000
Message-ID: <476577.rc2669990203@nixpkgs.nixlore.dev>
In-Reply-To: <476577.rc2669079044@nixpkgs.nixlore.dev>
References: <476577@nixpkgs.nixlore.dev> <476577.rc2669079044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476577#discussion_r2669990203
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rancher/auto-deploy.nix b/nixos/tests/rancher/auto-deploy.nix
> @@ -98,36 +157,125 @@ in
> [...]
>                  restartPolicy = "OnFailure";
>                };
>              };
>            };
>          };
> +        autoDeployCharts = {
> +          # regular test chart that should get installed
> +          hello = testChart;

Glad you noticed! I prefixed all charts/manifests now
